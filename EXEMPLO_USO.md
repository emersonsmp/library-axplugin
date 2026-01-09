# Exemplo de Uso do AxPlugin

Este é um exemplo de como usar o plugin AxPlugin em seu aplicativo Android.

## Instalação

1. Copie o arquivo `axplugin-release.aar` para a pasta `libs` do seu projeto
2. Adicione no seu `build.gradle` (módulo app):

```gradle
dependencies {
    implementation files('libs/axplugin-release.aar')
}
```

## Uso Básico

```kotlin
import com.axplugin.AxPlugin
import com.axplugin.AxPluginEvents

class MainActivity : AppCompatActivity() {

    private val axPlugin = AxPlugin()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // 1. Configurar o plugin com a chave e os handlers de eventos
        axPlugin.setup("sua-chave-aqui", object : AxPluginEvents {
            override fun onSuccess(value: Int) {
                // Chamado quando recebe uma medição bem-sucedida
                println("Velocidade: $value Mbps")
                // Atualizar UI, por exemplo:
                runOnUiThread {
                    speedTextView.text = "$value Mbps"
                }
            }

            override fun onFail(value: String) {
                // Chamado quando ocorre um erro
                println("Erro: $value")
                runOnUiThread {
                    Toast.makeText(this@MainActivity, "Erro: $value", Toast.LENGTH_SHORT).show()
                }
            }
        })

        // 2. Iniciar o teste
        axPlugin.start()

        // 3. Para parar o teste (exemplo: quando sair da activity)
        // axPlugin.stop()
    }

    override fun onDestroy() {
        super.onDestroy()
        // Sempre parar o plugin ao destruir a activity
        axPlugin.stop()
    }
}
```

## Métodos Disponíveis

### `setup(axpluginKey: String, events: AxPluginEvents)`
Configura o plugin com uma chave de API e os handlers de eventos.

**Parâmetros:**
- `axpluginKey`: Chave de autenticação do plugin
- `events`: Interface com callbacks `onSuccess(value: Int)` e `onFail(value: String)`

### `start()`
Inicia o teste de velocidade. Retorna valores entre 21 e 248 simulando medições em Mbps.

### `stop()`
Para o teste de velocidade e libera os recursos.

## Notas

- O plugin gera valores aleatórios entre 21 e 248 (simulando Mbps)
- As medições ocorrem a cada 1 segundo
- É importante chamar `stop()` quando não precisar mais das medições para economizar recursos
- O plugin tem 90% de taxa de sucesso e 10% de falhas simuladas para testes
