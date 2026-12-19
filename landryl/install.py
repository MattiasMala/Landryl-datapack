"""Write the built data pack into the project folder itself.

The project lives in the world's datapacks folder, so sources and built pack share one
folder: Minecraft only reads pack.mcmeta and data/, and ignores everything else (src/,
definitions/, landryl/, beet.yml…). This plugin replaces only those two generated entries.
Never put hand-written files in data/: edit src/ and definitions/ instead.

Bolt modules are skipped: bolt removes them from the pack only at the very end of the
build, after this plugin has run.
"""

import shutil

from beet import Context
from bolt import Module

__all__ = ["beet_default"]


def beet_default(ctx: Context):
    root = ctx.directory
    shutil.rmtree(root / "data", ignore_errors=True)
    (root / "pack.mcmeta").unlink(missing_ok=True)

    if not ctx.data.description:
        ctx.data.description = ctx.project_description
    for path, file in ctx.data.list_files():
        if isinstance(file, Module):
            continue
        (root / path).parent.mkdir(parents=True, exist_ok=True)
        file.dump(root, path)
