@echo off
rem Checks the built data pack and the generated resource pack files with the game's own code
rem (no game window): tools\check_load.py loads every function and file, tools\check_moves.py
rem plays the attacks on a model world, tools\check_tree.py the skill trees and their passives,
rem tools\check_abilities.py the abilities and the effects of the attacks, tools\check_nodes.py
rem the other nodes of the skill trees, tools\check_body.py the body of the player during an
rem attack (it needs the mods Entity Model Features and Entity Texture Features in the mods
rem folder of the game instance), tools\check_hud_shader.py the shaders of the HUD on the
rem graphics card.
rem Run build.bat first. See docs\datapack\README.md.
cd /d "%~dp0"
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" --with jpype1 python tools\check_load.py
if errorlevel 1 goto end
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" --with jpype1 python tools\check_moves.py
if errorlevel 1 goto end
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" --with jpype1 python tools\check_tree.py
if errorlevel 1 goto end
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" --with jpype1 python tools\check_abilities.py
if errorlevel 1 goto end
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" --with jpype1 python tools\check_nodes.py
if errorlevel 1 goto end
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" --with jpype1 python tools\check_body.py
if errorlevel 1 goto end
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" --with moderngl python tools\check_hud_shader.py
:end
pause
