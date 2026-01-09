@echo off
echo ======================================
echo AxPlugin - Script de Build (Windows)
echo ======================================
echo.

REM Verifica se o Android SDK está instalado
if "%ANDROID_HOME%"=="" (
    echo [ERRO] ANDROID_HOME nao esta configurado!
    echo Por favor, instale o Android SDK e configure a variavel ANDROID_HOME
    echo.
    echo Exemplo:
    echo set ANDROID_HOME=C:\Users\SeuUsuario\AppData\Local\Android\Sdk
    echo set PATH=%%PATH%%;%%ANDROID_HOME%%\tools;%%ANDROID_HOME%%\platform-tools
    pause
    exit /b 1
)

echo [OK] Android SDK encontrado em: %ANDROID_HOME%
echo.

REM Tenta usar o Gradle Wrapper
if exist "gradlew.bat" (
    echo Usando Gradle Wrapper...
    call gradlew.bat :axplugin:assembleRelease
) else if exist "gradle" (
    echo Usando Gradle instalado globalmente...
    gradle :axplugin:assembleRelease
) else (
    echo [ERRO] Gradle nao encontrado!
    echo.
    echo Opcoes:
    echo 1. Inicializar o wrapper: gradle wrapper --gradle-version 8.2
    echo 2. Usar Android Studio para fazer o build
    pause
    exit /b 1
)

REM Verifica se o build foi bem-sucedido
if exist "axplugin\build\outputs\aar\axplugin-release.aar" (
    echo.
    echo ======================================
    echo [OK] Build concluido com sucesso!
    echo ======================================
    echo.
    echo Arquivo gerado em:
    echo axplugin\build\outputs\aar\axplugin-release.aar
    echo.
) else (
    echo.
    echo [ERRO] Build falhou ou arquivo .aar nao foi encontrado
    echo Verifique os logs acima para mais detalhes
)

pause
