@echo off
cd /d "%~dp0"
".tools\hugo\hugo.exe" server -D --disableFastRender
pause