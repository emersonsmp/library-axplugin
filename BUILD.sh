#!/bin/bash

echo "======================================"
echo "AxPlugin - Script de Build"
echo "======================================"
echo ""

# Verifica se o Android SDK está instalado
if [ -z "$ANDROID_HOME" ]; then
    echo "⚠️  ANDROID_HOME não está configurado!"
    echo "Por favor, instale o Android SDK e configure a variável ANDROID_HOME"
    echo ""
    echo "Exemplo:"
    echo "export ANDROID_HOME=~/Android/Sdk"
    echo "export PATH=\$PATH:\$ANDROID_HOME/tools:\$ANDROID_HOME/platform-tools"
    exit 1
fi

echo "✅ Android SDK encontrado em: $ANDROID_HOME"
echo ""

# Verifica se o Gradle está instalado ou se o wrapper existe
if [ -f "./gradlew" ]; then
    echo "Usando Gradle Wrapper..."
    chmod +x ./gradlew
    ./gradlew :axplugin:assembleRelease
elif command -v gradle &> /dev/null; then
    echo "Usando Gradle instalado globalmente..."
    gradle :axplugin:assembleRelease
else
    echo "⚠️  Gradle não encontrado!"
    echo ""
    echo "Opções:"
    echo "1. Instalar Gradle: brew install gradle (macOS) ou apt-get install gradle (Linux)"
    echo "2. Inicializar o wrapper: gradle wrapper --gradle-version 8.2"
    echo "3. Usar Android Studio para fazer o build"
    exit 1
fi

# Verifica se o build foi bem-sucedido
if [ -f "./axplugin/build/outputs/aar/axplugin-release.aar" ]; then
    echo ""
    echo "======================================"
    echo "✅ Build concluído com sucesso!"
    echo "======================================"
    echo ""
    echo "Arquivo gerado em:"
    echo "./axplugin/build/outputs/aar/axplugin-release.aar"
    echo ""
else
    echo ""
    echo "⚠️  Build falhou ou arquivo .aar não foi encontrado"
    echo "Verifique os logs acima para mais detalhes"
fi
