# Quick Start - AxPlugin

Guia rápido para gerar e usar o plugin AxPlugin.

## 🚀 Gerar o .aar (3 passos)

### 1. Verifique os pré-requisitos
```bash
# Você precisa ter o Android SDK instalado
# Verifique se ANDROID_HOME está configurado:
echo $ANDROID_HOME
```

### 2. Inicialize o Gradle Wrapper (apenas primeira vez)
```bash
# Se você tem Gradle instalado:
gradle wrapper --gradle-version 8.2

# OU instale Gradle:
# macOS: brew install gradle
# Linux: apt-get install gradle
# Windows: baixe de https://gradle.org/install/
```

### 3. Compile o projeto
```bash
# macOS/Linux:
./gradlew :axplugin:assembleRelease

# Windows:
gradlew.bat :axplugin:assembleRelease

# OU use o script auxiliar:
./BUILD.sh      # macOS/Linux
BUILD.bat       # Windows
```

**Arquivo gerado em:** `axplugin/build/outputs/aar/axplugin-release.aar`

---

## 📦 Usar o plugin no seu app

### 1. Adicione o .aar ao seu projeto
```
seu-app/
└── libs/
    └── axplugin-release.aar
```

### 2. Configure o build.gradle
```gradle
dependencies {
    implementation files('libs/axplugin-release.aar')
}
```

### 3. Use no código
```kotlin
import com.axplugin.AxPlugin
import com.axplugin.AxPluginEvents

class MainActivity : AppCompatActivity() {
    private val plugin = AxPlugin()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // Setup
        plugin.setup("minha-chave", object : AxPluginEvents {
            override fun onSuccess(value: Int) {
                Log.d("AxPlugin", "Velocidade: $value Mbps")
            }

            override fun onFail(value: String) {
                Log.e("AxPlugin", "Erro: $value")
            }
        })

        // Start
        plugin.start()
    }

    override fun onDestroy() {
        super.onDestroy()
        plugin.stop()
    }
}
```

---

## 📊 O que o plugin faz?

- ✅ Gera valores aleatórios de 21 a 248 (simulando Mbps)
- ✅ Retorna um valor a cada 1 segundo
- ✅ 90% de chance de sucesso, 10% de falha
- ✅ Callbacks na Main Thread (pode atualizar UI)

---

## ⚠️ Problemas Comuns

### "ANDROID_HOME não está configurado"
```bash
# Configure ANDROID_HOME para o diretório do SDK

# macOS/Linux:
export ANDROID_HOME=~/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools

# Windows:
set ANDROID_HOME=C:\Users\SeuUsuario\AppData\Local\Android\Sdk
```

### "Gradle não encontrado"
```bash
# Opção 1: Instale Gradle
brew install gradle  # macOS
apt-get install gradle  # Linux

# Opção 2: Use Android Studio
# Abra o projeto e use: Build > Make Module 'axplugin'
```

### "Java não encontrado"
```bash
# Instale Java 17 ou superior
# macOS: brew install openjdk@17
# Linux: apt-get install openjdk-17-jdk
# Windows: baixe de https://adoptium.net/
```

---

## 💡 Dicas

1. **Sempre chame `stop()`** quando não precisar mais do plugin
2. **Configure antes de usar** - chame `setup()` antes de `start()`
3. **Teste os callbacks** - verifique se onSuccess e onFail funcionam
4. **Use na Main Thread** - os callbacks já vêm na thread principal

---

## 📚 Documentação Completa

- `README.md` - Documentação completa do projeto
- `EXEMPLO_USO.md` - Exemplos detalhados de uso
- `ESTRUTURA_PROJETO.md` - Estrutura e componentes

---

## 🎯 Pronto!

Agora você tem um plugin Android funcional para testar integrações! 🚀
