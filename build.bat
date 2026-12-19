@echo off
rem Rebuilds the data pack (pack.mcmeta and data/ in this folder), the previews and the
rem per-weapon resource pack files (hotbar models, emblem icons).
cd /d "%~dp0"
uv run --project "C:\Users\User\Documents\mcbeet-projects\beet" beet build
if not errorlevel 1 echo. & echo Done. In game: /reload (F3+T too if a weapon model changed), then /function weapons:list
pause
