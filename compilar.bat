@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist build mkdir build
javac --release 17 -encoding UTF-8 -cp "lib/*" -d build @fuentes.txt
pause
