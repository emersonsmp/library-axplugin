crie um plugin.aar bem simples ele apenas precisa ter 
setup()
start()
stop()

//handlers que vou passar, exemplo:
axpluginEvents events {
    case succes:
        MySuccessMethod(value);
    case fail:
        MyFailMethod(value);
}

MySuccessMethod(value){
    print(value);
}

MyFailMethod(value){
    print(value);
}

//configuracao
### axPlugin.setup(axpluginKey, events);

//start teste
### axPlugin.start()
aqui ele deve retornar nos handlers que passamos nas configuracoes;
ele deve devolver apenas numero, exemplo:
range de 21 até 248; (simulando medicao de velocidade de internet)

//parar teste
### axPlugin.stop()


a ideia aqui é apenas simular entao faca algo extremamente simples, eu so vou usar esse aar pra testar um plugin que pretendo fazer futuramente.