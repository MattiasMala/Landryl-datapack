@echo off
rem Rebuilds resourcepacks\Landryl Weapons Resources (NewDefault without blocks + the tooltip GUI + weapons fonts),
rem then the data pack, which writes the per-weapon files (hotbar models, emblem icons) into it.
cd /d "%~dp0"
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" python tools\build_resource_pack.py
if errorlevel 1 goto end
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" beet build
if not errorlevel 1 echo. & echo Done. In game: F3+T to reload resources, /reload for the data pack.
:end
pause
