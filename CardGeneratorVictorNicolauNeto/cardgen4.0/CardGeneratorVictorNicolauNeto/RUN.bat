@echo off
cd /d "%~dp0"
echo Executando CardGenerator...
.\gradlew.bat bootRun
pause