@echo off
chcp 65001 >nul
cd /d "%~dp0"
java "-Dfile.encoding=UTF-8" -cp "build;lib/*" co.eduges.web.Servidor
pause
