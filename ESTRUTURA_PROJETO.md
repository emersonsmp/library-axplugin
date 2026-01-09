# Estrutura do Projeto AxPlugin

## Arquivos Criados

```
plugin/
│
├── axplugin/                           # Módulo da biblioteca Android
│   ├── src/
│   │   └── main/
│   │       ├── AndroidManifest.xml     # Manifest do módulo
│   │       └── java/com/axplugin/
│   │           ├── AxPlugin.kt         # Classe principal do plugin
│   │           └── AxPluginEvents.kt   # Interface de callbacks
│   │
│   ├── build.gradle                    # Configuração do módulo
│   ├── proguard-rules.pro              # Regras ProGuard
│   └── consumer-rules.pro              # Regras para consumidores
│
├── gradle/
│   └── wrapper/
│       └── gradle-wrapper.properties   # Configuração do wrapper
│
├── build.gradle                        # Configuração raiz do Gradle
├── settings.gradle                     # Configuração de módulos
├── gradle.properties                   # Propriedades do Gradle
│
├── gradlew                             # Script wrapper Unix/Mac
├── gradlew.bat                         # Script wrapper Windows
│
├── BUILD.sh                            # Script auxiliar de build (Unix/Mac)
├── BUILD.bat                           # Script auxiliar de build (Windows)
│
├── README.md                           # Documentação principal
├── EXEMPLO_USO.md                      # Exemplos de uso do plugin
├── ESTRUTURA_PROJETO.md                # Este arquivo
└── propose.md                          # Proposta original
```

## Descrição dos Componentes

### 1. AxPlugin.kt
Classe principal que implementa:
- `setup(axpluginKey, events)` - Configuração inicial
- `start()` - Inicia simulação (gera valores 21-248 a cada 1s)
- `stop()` - Para a simulação

### 2. AxPluginEvents.kt
Interface com callbacks:
- `onSuccess(value: Int)` - Sucesso com valor de velocidade
- `onFail(value: String)` - Falha com mensagem de erro

### 3. build.gradle (módulo)
Configurações:
- Android Library plugin
- Kotlin plugin
- Min SDK: 21 (Android 5.0)
- Target SDK: 34 (Android 14)
- Kotlin JVM target: Java 17

### 4. Scripts de Build
- **BUILD.sh**: Script Unix/Mac para facilitar o build
- **BUILD.bat**: Script Windows para facilitar o build
- Verificam Android SDK e executam o build automaticamente

## Como Usar Este Projeto

### Passo 1: Pré-requisitos
1. Instale o Android SDK
2. Configure ANDROID_HOME:
   ```bash
   # Unix/Mac
   export ANDROID_HOME=~/Android/Sdk
   export PATH=$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools

   # Windows
   set ANDROID_HOME=C:\Users\SeuUsuario\AppData\Local\Android\Sdk
   ```

### Passo 2: Inicializar Gradle Wrapper (primeira vez)
```bash
# Se você tem Gradle instalado
gradle wrapper --gradle-version 8.2
```

### Passo 3: Build do .aar

#### Opção A: Usando os scripts auxiliares
```bash
# Unix/Mac
chmod +x BUILD.sh
./BUILD.sh

# Windows
BUILD.bat
```

#### Opção B: Usando Gradle diretamente
```bash
# Unix/Mac
./gradlew :axplugin:assembleRelease

# Windows
gradlew.bat :axplugin:assembleRelease
```

#### Opção C: Android Studio
1. Abra o projeto
2. Build > Make Module 'axplugin'

### Passo 4: Localizar o .aar
O arquivo será gerado em:
```
axplugin/build/outputs/aar/axplugin-release.aar
```

## Características do Plugin

### Funcionamento
- Gera valores aleatórios entre 21 e 248 (simulando Mbps)
- Intervalo de 1 segundo entre medições
- Taxa de sucesso: 90%
- Taxa de falha: 10% (para simulação)

### Uso de Memória
- Extremamente leve
- Usa Handler para agendamento
- Não cria threads extras
- Limpa recursos no stop()

### Thread Safety
- Callbacks executados na Main Thread (Looper.getMainLooper())
- Seguro para atualizar UI diretamente nos callbacks

## Exemplo Rápido de Integração

```kotlin
val plugin = AxPlugin()

plugin.setup("minha-chave", object : AxPluginEvents {
    override fun onSuccess(value: Int) {
        println("Velocidade: $value Mbps")
    }

    override fun onFail(value: String) {
        println("Erro: $value")
    }
})

plugin.start()  // Inicia medições
// ...
plugin.stop()   // Para medições
```

## Próximos Passos

1. ✅ Estrutura do projeto criada
2. ✅ Código implementado
3. ⏳ Gerar o .aar (execute o build)
4. ⏳ Integrar no seu app de testes
5. ⏳ Testar funcionalidade

## Notas Importantes

- Este é um plugin de **simulação** apenas
- Os valores são **aleatórios** e não representam velocidade real
- Perfeito para testar integrações de plugins
- Não requer permissões especiais do Android
- Não acessa internet ou recursos do sistema

## Suporte

Para mais detalhes, consulte:
- `README.md` - Documentação geral
- `EXEMPLO_USO.md` - Exemplos detalhados de código
