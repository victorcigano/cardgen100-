@echo off
cd /d "%~dp0"
echo Testando projeto...
.\gradlew.bat test
echo.
echo Buildando projeto...
.\gradlew.bat build
echo.
echo CONCLUIDO! Acesse: http://localhost:8080
pause