package com.axplugin

/**
 * Interface para receber callbacks de eventos do plugin
 */
interface AxPluginEvents {
    /**
     * Chamado quando o teste retorna um valor com sucesso
     * @param value valor da medição (entre 21 e 248)
     */
    fun onSuccess(value: Int)

    /**
     * Chamado quando ocorre uma falha no teste
     * @param value mensagem de erro
     */
    fun onFail(value: String)
}
