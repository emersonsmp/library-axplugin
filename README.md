# AxPlugin - Plugin Android para Simulação de Teste de Velocidade

Plugin Android (.aar) extremamente simples que simula testes de velocidade de internet retornando valores aleatórios entre 21 e 248 Mbps.

## Estrutura do Projeto

```
plugin/
├── axplugin/                    # Módulo da biblioteca
│   ├── src/main/
│   │   ├── AndroidManifest.xml
│   │   └── java/com/axplugin/
│   │       ├── AxPlugin.kt       # Classe principal
│   │       └── AxPluginEvents.kt # Interface de eventos
│   └── build.gradle
├── build.gradle                  # Configuração raiz
├── settings.gradle
└── gradle.properties
```

## Como Gerar o .aar

### Opção 1: Usando Gradle Wrapper (se já tiver o Android SDK instalado)

```bash
# Primeiro, inicialize o gradle wrapper
gradle wrapper --gradle-version 8.2

# Depois, gere o .aar
./gradlew :axplugin:assembleRelease
```

O arquivo .aar será gerado em: `axplugin/build/outputs/aar/axplugin-release.aar`

### Opção 2: Usando Android Studio

1. Abra o projeto no Android Studio
2. No menu: Build > Make Module 'axplugin'
3. O arquivo .aar estará em `axplugin/build/outputs/aar/`

### Opção 3: Usando Gradle direto (se instalado globalmente)

```bash
gradle :axplugin:assembleRelease
```

## API do Plugin

### Métodos Principais

#### `setup(axpluginKey: String, events: AxPluginEvents)`
Configura o plugin com uma chave e handlers de eventos.

#### `start()`
Inicia o teste de velocidade. Gera valores aleatórios entre 21 e 248 a cada segundo.

#### `stop()`
Para o teste de velocidade.

### Interface de Eventos

```kotlin
interface AxPluginEvents {
    fun onSuccess(value: Int)      // Chamado com o valor da medição (21-248)
    fun onFail(value: String)       // Chamado em caso de erro
}
```

## Exemplo de Uso

Veja o arquivo `EXEMPLO_USO.md` para um exemplo completo de como integrar o plugin em seu app.

## Características

- ✅ Extremamente simples e leve
- ✅ Simula medições de velocidade (21-248 Mbps)
- ✅ Callbacks de sucesso e falha
- ✅ Medições periódicas (1 por segundo)
- ✅ 90% taxa de sucesso, 10% falhas simuladas
- ✅ Fácil integração

## Requisitos

- Android SDK mínimo: API 21 (Android 5.0)
- Android SDK alvo: API 34 (Android 14)
- Kotlin 1.9.0+
- Java 17+

## Notas

Este plugin foi criado apenas para fins de teste e simulação. Os valores gerados são completamente aleatórios e não representam medições reais de velocidade de internet.
