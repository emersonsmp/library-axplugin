package com.axplugin

import android.os.Handler
import android.os.Looper
import kotlin.random.Random

/**
 * Plugin simples para simular testes de velocidade de internet
 */
class AxPlugin {
    private var apiKey: String? = null
    private var events: AxPluginEvents? = null
    private var isRunning = false
    private val handler = Handler(Looper.getMainLooper())
    private var runnable: Runnable? = null

    /**
     * Configura o plugin com a chave de API e os handlers de eventos
     * @param axpluginKey chave de autenticação do plugin
     * @param events interface com callbacks de sucesso e falha
     */
    fun setup(axpluginKey: String, events: AxPluginEvents) {
        this.apiKey = axpluginKey
        this.events = events
    }

    /**
     * Inicia o teste de velocidade
     * Retorna valores aleatórios entre 21 e 248 simulando medições de velocidade
     */
    fun start() {
        if (apiKey == null || events == null) {
            events?.onFail("Plugin não configurado. Chame setup() primeiro.")
            return
        }

        if (isRunning) {
            events?.onFail("Teste já está em execução")
            return
        }

        isRunning = true

        // Simula medições periódicas de velocidade
        runnable = object : Runnable {
            override fun run() {
                if (isRunning) {
                    // Gera um valor aleatório entre 21 e 248 (simulando Mbps)
                    val speed = Random.nextInt(21, 249)

                    // 90% de chance de sucesso, 10% de falha (para simular erros ocasionais)
                    if (Random.nextDouble() < 0.9) {
                        events?.onSuccess(speed)
                    } else {
                        events?.onFail("Erro na medição")
                    }

                    // Agenda próxima medição em 1 segundo
                    handler.postDelayed(this, 1000)
                }
            }
        }

        // Inicia as medições
        handler.post(runnable!!)
    }

    /**
     * Para o teste de velocidade
     */
    fun stop() {
        isRunning = false
        runnable?.let {
            handler.removeCallbacks(it)
        }
    }
}
