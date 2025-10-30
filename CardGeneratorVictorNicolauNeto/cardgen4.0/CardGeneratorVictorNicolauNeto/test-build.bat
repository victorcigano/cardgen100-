@echo off
echo ========================================
echo  TESTE DE BUILD - CardGenerator
echo ========================================
echo.

echo [1/4] Verificando Java...
java -version
if %errorlevel% neq 0 (
    echo ERRO: Java nao encontrado!
    pause
    exit /b 1
)
echo ✓ Java OK
echo.

echo [2/4] Limpando build anterior...
.\gradlew.bat clean
echo ✓ Clean OK
echo.

echo [3/4] Executando testes...
.\gradlew.bat test
if %errorlevel% neq 0 (
    echo ERRO: Testes falharam!
    pause
    exit /b 1
)
echo ✓ Testes OK
echo.

echo [4/4] Buildando aplicacao...
.\gradlew.bat build
if %errorlevel% neq 0 (
    echo ERRO: Build falhou!
    pause
    exit /b 1
)
echo ✓ Build OK
echo.

echo ========================================
echo  BUILD CONCLUIDO COM SUCESSO!
echo ========================================
echo.
echo JAR gerado em: build\libs\
dir build\libs\*.jar
echo.
echo Para executar: java -jar build\libs\CardGeneratorVictorNicolauNeto-0.0.1-SNAPSHOT.jar
echo URL: http://localhost:8080
echo.
pause