"""Draws glyphs of the HUD with the text shaders of the resource pack on the graphics card,
without opening the game, and compares what comes out with what landryl/hud.py says they draw:
- the shaders compile and link in every form the game builds them in (the defines of its text
  pipelines), with the game's own includes;
- a glyph of the HUD stands on the whole screen pixels landryl/hud.py works out (screen_corner,
  screen_pixel) and each of its pixels is the mean of the texture it covers (as_drawn), on
  screens of several sizes and GUI scales, and nothing of what lies beside the glyph on the
  page of the font comes in: so previews/hud.png, drawn by the same functions, is what the
  game shows;
- the sides of a shape are alike: the diamond and a ready square are their own mirror, left to
  right, top to bottom and corner to corner; a square is the same pixels in each of the three
  slots; the frames of the two bars are the same pixels;
- text that is not the HUD's is drawn pixel for pixel as the game's own shaders draw it.

    uv run --project <beet monorepo> --with moderngl python tools/check_hud_shader.py

Run it after a build. It needs a graphics card with OpenGL 3.3, as the game does.
"""
import json
import re
import struct
import sys
import zipfile
from pathlib import Path

import moderngl
import yaml
from PIL import Image, ImageChops, ImageOps

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))
from landryl.hud import BAR_LEFT, FILL_STEPS, FRAME_STARTS, HUD_HEIGHT, HUD_WIDTH, LINE_TOP, LINE_X, READY, SLOT_ICON, SLOT_SIZE, SNAP, SUPER_SIZE, ULTIMATE_SIZE  # noqa: E402
from landryl.hud import CUT_ALPHA, as_drawn, screen_corner, screen_pixel, screen_step, slot_x  # noqa: E402

CONFIG = yaml.safe_load((PROJECT / "beet.yml").read_text(encoding="utf-8"))["meta"]["weapons"]
JAR = zipfile.ZipFile(CONFIG["game_jar"])
RESOURCES = (PROJECT / CONFIG["resource_pack"]).resolve()
# the defines of the game's text pipelines (RenderPipelines: text, gui_text, text_grayscale,
# gui_text_grayscale, text_see_through, text_grayscale_see_through and the polygon offset ones)
PIPELINES = [(), ("IS_GUI",), ("IS_GRAYSCALE",), ("IS_GUI", "IS_GRAYSCALE"), ("IS_SEE_THROUGH",), ("IS_GRAYSCALE", "IS_SEE_THROUGH")]
# screens: width, height, GUI scale (2560 x 1440 at 6 and 1920 x 1080 at 4: the scales the game
# picks by itself, the hotbar nearest the HUD; the last two are not a whole number of GUI pixels)
SCREENS = [(1920, 1080, 2), (1920, 1080, 4), (1920, 996, 2), (1920, 1009, 3), (2560, 1440, 3), (2560, 1440, 6), (1366, 768, 2), (3840, 2160, 4), (3840, 2160, 9), (854, 480, 1), (1921, 1081, 3), (1367, 769, 2)]
HOTBAR = 182  # GUI pixels across the game's hotbar, in the middle of the GUI's width
PAGE = 256  # a page of the game's font atlas (FontTexture)
BESIDE = (255, 0, 255, 255)  # what lies beside a glyph on its page here: seen at once if it comes in
BACK = (96, 118, 80, 255)
NEAR = 4  # of 255: what the rounding of 8-bit colours may differ by

failures = []


def fail(text):
    failures.append(text)
    print("FAIL", text)


def source(name, defines, own=False):
    """A text shader as the game hands it to the graphics card (GlslPreprocessor): the file of
    the resource pack (`own`: the game's own), every #moj_import replaced by the game's
    include, one #version line, then the defines of the pipeline."""
    path = f"assets/minecraft/shaders/core/{name}"
    text = JAR.read(path).decode("utf-8") if own else (RESOURCES / path).read_text(encoding="utf-8")
    imported = re.compile(r"#moj_import <(\w+):([\w./]+)>")
    while imported.search(text):
        text = imported.sub(lambda found: JAR.read(f"assets/{found.group(1)}/shaders/include/{found.group(2)}").decode("utf-8"), text)
    text = re.sub(r"#version \d+\n", "", text)
    return "#version 330\n" + "".join(f"#define {define}\n" for define in defines) + text


def program(context, defines, own=False):
    return context.program(vertex_shader=source("text.vsh", defines, own), fragment_shader=source("text.fsh", defines, own))


class Screen:
    """A screen of the game: the GUI's projection (GuiRenderer: the top left corner at 0, 0,
    `gui` GUI pixels across and down), the blocks of uniforms the text shaders read, and the
    blending of the text pipelines."""

    def __init__(self, context, width, height, gui):
        self.context, self.width, self.height = context, width, height
        self.target = context.simple_framebuffer((width, height), components=4)
        projection = struct.pack("16f", 2 / gui[0], 0, 0, 0, 0, -2 / gui[1], 0, 0, 0, 0, -0.001, 0, -1, 1, 0, 1)
        identity = (1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1)
        self.blocks = {
            "Projection": context.buffer(projection),
            # mat4 ModelViewMat, vec4 ColorModulator, vec3 ModelOffset, mat4 TextureMat
            "DynamicTransforms": context.buffer(struct.pack("16f 4f 4f 16f", *identity, 1, 1, 1, 1, 0, 0, 0, 0, *identity)),
            # ivec3 CameraBlockPos, vec3 CameraOffset, vec2 ScreenSize, float GlintAlpha, float GameTime, int MenuBlurRadius, int UseRgss
            "Globals": context.buffer(struct.pack("3i 4x 3f 4x 2f 2f 2i 8x", 0, 0, 0, 0, 0, 0, width, height, 1, 0, 0, 0)),
        }

    def draw(self, shaders, page, quads):
        """The picture of the screen after `quads` of one page of the font: (left, top, right,
        bottom in GUI pixels, the same in texels of the page, colour). Two triangles a quad,
        its corners in the game's order."""
        for binding, (name, block) in enumerate(self.blocks.items()):
            if name in shaders:
                shaders[name].binding = binding
                block.bind_to_uniform_block(binding)
        texture = self.context.texture(page.size, 4, page.tobytes())
        texture.filter = (moderngl.NEAREST, moderngl.NEAREST)
        texture.use(0)
        shaders["Sampler0"].value = 0
        corners, order = [], []
        for index, (place, texels, colour) in enumerate(quads):
            (left, top, right, bottom), (u0, v0, u1, v1) = place, [(texels[0] + 0.01) / PAGE, (texels[1] + 0.01) / PAGE, (texels[2] - 0.01) / PAGE, (texels[3] - 0.01) / PAGE]
            tint = [channel / 255 for channel in colour]
            for x, y, u, v in ((left, top, u0, v0), (left, bottom, u0, v1), (right, bottom, u1, v1), (right, top, u1, v0)):
                corners += [x, y, 0, *tint, u, v]
            order += [index * 4 + corner for corner in (0, 1, 2, 2, 3, 0)]
        points = self.context.buffer(struct.pack(f"{len(corners)}f", *corners))
        mesh = self.context.vertex_array(shaders, [(points, "3f 4f 2f", "Position", "Color", "UV0")], index_buffer=self.context.buffer(struct.pack(f"{len(order)}I", *order)))
        self.target.use()
        self.target.clear(*(channel / 255 for channel in BACK))
        self.context.enable(moderngl.BLEND)
        self.context.blend_func = (moderngl.SRC_ALPHA, moderngl.ONE_MINUS_SRC_ALPHA, moderngl.ONE, moderngl.ONE_MINUS_SRC_ALPHA)
        mesh.render(moderngl.TRIANGLES)
        picture = Image.frombytes("RGBA", (self.width, self.height), self.target.read(components=4)).transpose(Image.FLIP_TOP_BOTTOM)
        for used in (texture, points, mesh):
            used.release()
        return picture

    def release(self):
        self.target.release()
        for block in self.blocks.values():
            block.release()


def apart(one, other, doubt=None):
    """The largest difference of a channel between two pictures of one size, but at the
    pixels of the mask `doubt`."""
    difference = ImageChops.difference(one.convert("RGB"), other.convert("RGB"))
    if doubt is not None:
        difference.paste((0, 0, 0), mask=doubt)
    return max(high for _, high in difference.getextrema())


def on_page(image):
    """A page of the font with a glyph on it, and where it lies in texels."""
    left = min(7, PAGE - image.width)
    page = Image.new("RGBA", (PAGE, PAGE), BESIDE)
    page.paste(image, (left, 9))
    return page, (left, 9, left + image.width, 9 + image.height)


def main():
    context = moderngl.create_standalone_context(require=330)
    for defines in PIPELINES:
        try:
            program(context, defines).release()
        except moderngl.Error as error:
            fail(f"the text shaders do not compile with the defines {defines or 'of the plain text'}: {error}")
    if failures:
        return
    print(f"shaders: core/text.vsh and core/text.fsh of the resource pack compile and link in the {len(PIPELINES)} forms of the game's text pipelines ({context.info['GL_RENDERER']})")

    font = json.loads((RESOURCES / "assets/weapons/font/hud.json").read_text(encoding="utf-8"))
    glyphs = {}  # name: (texture, top, height, width) in HUD pixels from the top of the line
    for provider in font["providers"]:
        if provider["type"] == "bitmap":
            image = Image.open(RESOURCES / "assets/weapons/textures" / provider["file"].removeprefix("weapons:")).convert("RGBA")
            glyphs[provider["file"].rsplit("/", 1)[1].removesuffix(".png")] = (image, 7 - provider["ascent"], provider["height"], round(image.width * provider["height"] / image.height))

    def first(pattern):
        return next(name for name in glyphs if re.fullmatch(pattern, name))

    full_diamond, square, icon, ultimate, line_bit = first(r"diamond_[0-9a-f]{6}"), first(rf"slot_[0-9a-f]{{6}}_{FILL_STEPS}"), first(r"icon_\w+_bright"), first(r"ultimate_\w+_bright"), first(r"line_[0-9a-f]{6}_64")
    placed = [("diamond_empty", 0), (full_diamond, 0), (ultimate, (SUPER_SIZE - ULTIMATE_SIZE) // 2), (square, slot_x(0)), (square, slot_x(1)), (square, slot_x(2)), ("slot_empty", slot_x(1)),
              (icon, slot_x(0) + (SLOT_SIZE - SLOT_ICON) // 2), ("health_track", BAR_LEFT), ("health_frame", BAR_LEFT), ("mana_frame", BAR_LEFT), ("health_tip", BAR_LEFT + 37), ("line_track", LINE_X), (line_bit, LINE_X + 5)]
    placed += [(f"line_frame_{index}", LINE_X + start) for index, start in enumerate(FRAME_STARTS)]
    own, pack = program(context, ("IS_GUI",), own=True), program(context, ("IS_GUI",))
    ready = tuple(int(READY[index:index + 2], 16) for index in (1, 3, 5)) + (255,)
    worst = 0
    for width, height, scale in SCREENS:
        # the projection of the GUI: the screen over the GUI scale, and the same rounded up to
        # whole GUI pixels (the width the game centres the boss bar's name on)
        for gui in {(width / scale, height / scale), (-(-width // scale), -(-height // scale))}:
            screen = Screen(context, width, height, gui)
            step = screen_step(height, width, scale)
            corner, line_left = screen_corner(height, step), -(-width // scale) // 2 - HUD_WIDTH // 2
            box = (corner[0] - 8, corner[1] - 8, corner[0] + screen_pixel(HUD_WIDTH, step) + 8, corner[1] + screen_pixel(HUD_HEIGHT, step) + 8)
            drawn = {}
            for name, x in placed:
                image, top, tall, wide = glyphs[name]
                page, texels = on_page(image)
                picture = screen.draw(pack, page, [((line_left + x, LINE_TOP + top, line_left + x + wide, LINE_TOP + top + tall), texels, ready)])
                left, upper = corner[0] + screen_pixel(x, step), corner[1] + screen_pixel(top, step)
                size = (screen_pixel(x + wide, step) - screen_pixel(x, step), screen_pixel(top + tall, step) - screen_pixel(top, step))
                wanted = Image.new("RGBA", (width, height), BACK)
                wanted.alpha_composite(as_drawn(image, *size), (left, upper))
                # a pixel whose mean opacity is within the rounding of 8-bit colours of the cut
                # may be left out on one side and kept on the other: it is not compared
                doubt = Image.new("L", (width, height), 0)
                doubt.paste(as_drawn(image, *size, cut=False).getchannel("A").point(lambda value: 255 if abs(value - CUT_ALPHA) <= NEAR else 0), (left, upper))
                # the whole screen: nothing of the glyph is left at the top, where the game put it
                off = apart(picture, wanted, doubt)
                worst = max(worst, off)
                if off > NEAR:
                    fail(f"{width} x {height}, GUI scale {scale}: {name} at {x} is not drawn as landryl/hud.py draws it (a channel {off} of 255 apart)")
                drawn[(name, x)] = picture.crop((left, upper, left + size[0], upper + size[1]))
            for name in ("diamond_empty", full_diamond, square, "slot_empty"):
                shape = drawn[(name, slot_x(1) if name == "slot_empty" else 0 if "diamond" in name else slot_x(0))]
                turns = {"left to right": ImageOps.mirror(shape), "top to bottom": ImageOps.flip(shape), "corner to corner": shape.transpose(Image.TRANSPOSE)}
                for way, turned in turns.items():
                    if turned.size != shape.size or apart(shape, turned) > 1:
                        fail(f"{width} x {height}, GUI scale {scale}: the sides of {name} are not alike ({way})")
            if any(drawn[(square, slot_x(slot))].size != drawn[(square, slot_x(0))].size or apart(drawn[(square, slot_x(slot))], drawn[(square, slot_x(0))]) > 1 for slot in (1, 2)):
                fail(f"{width} x {height}, GUI scale {scale}: a square is not the same pixels in the three slots")
            if drawn[("health_frame", BAR_LEFT)].size != drawn[("mana_frame", BAR_LEFT)].size or apart(drawn[("health_frame", BAR_LEFT)], drawn[("mana_frame", BAR_LEFT)]) > 1:
                fail(f"{width} x {height}, GUI scale {scale}: the frames of the two bars are not the same pixels")
            # text that is not the HUD's: white, and the HUD colour lower than a boss bar's name
            image = glyphs[full_diamond][0]
            page, texels = on_page(image)
            for colour, y in (((255, 255, 255, 255), 5), (ready, 120)):
                quad = [((37, y, 37 + SUPER_SIZE, y + SUPER_SIZE), texels, colour)]
                if apart(screen.draw(pack, page, quad), screen.draw(own, page, quad)) > 0:
                    fail(f"{width} x {height}, GUI scale {scale}: text that is not the HUD's is not drawn as the game's own shaders draw it")
            screen.release()
        hotbar = (-(-width // scale) // 2 - HOTBAR // 2) * scale
        if corner[0] + screen_pixel(HUD_WIDTH, step) >= hotbar:
            fail(f"{width} x {height}, GUI scale {scale}: the HUD ends at {corner[0] + screen_pixel(HUD_WIDTH, step)}, on the game's hotbar (from {hotbar})")
        print(f"hud on {width} x {height} at GUI scale {scale}: ends at {corner[0] + screen_pixel(HUD_WIDTH, step)} against the hotbar at {hotbar}; {step}/{SNAP} screen pixels a HUD pixel, {screen_pixel(HUD_HEIGHT, step)} pixels tall ({screen_pixel(HUD_HEIGHT, step) * 100 / height:.1f}% of the screen), its corner at {corner}; a box of {box[2] - box[0]} x {box[3] - box[1]} pixels around it")
    print(f"glyphs: {len(placed)} places on {len(SCREENS)} screens drawn as landryl/hud.py draws them (at most {worst} of 255 apart), the sides of the diamond and of a square alike, a square the same in the three slots, other text as the game draws it")


main()
print("FAILURES:" if failures else "no failures", len(failures) or "")
sys.exit(1 if failures else 0)
