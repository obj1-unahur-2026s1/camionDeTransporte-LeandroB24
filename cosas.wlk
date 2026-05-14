object knightRider {
    method peso() = 500
    method nivelDePeligrosidad() = 10
}

object bumblebee {
    //Solo puede ser auto o robot
    var formaActual = auto
    method peso() = 800
    method nivelDePeligrosidad() = formaActual.nivel()
    method cambiarForma(forma){
        formaActual = forma
    }
}

object auto {
    method nivel() = 15
}
object robot {
    method nivel() = 30
}

object paqueteDeLadrillos{
    var cantidadDeLadrillos =  10
    method peso() = 2 * cantidadDeLadrillos
    method nivelDePeligrosidad() = 2
    method cambiarCantidad(cant){
        cantidadDeLadrillos = cant
    }
}

object arena {
    var property peso = 10
    method nivelDePeligrosidad() = 1
}

object bateria {
    var estaConMisiles = false
    method peso(){
        if(estaConMisiles){
            return 300
        }else{
            return 200
        }
    }
    //ALTERNATIVA CORTA: method peso() = if (estaConMisiles) 300 else 200
    method cargarYDescargarMisiles(){
        estaConMisiles = !estaConMisiles
    }
}

object contenedor {
    const cosasContenidas = []
    method peso() = 100 + self.pesoDeCosasContenidas()
    method pesoDeCosasContenidas(){
        cosasContenidas.sum({c => c.peso()})
    }
    method nivelDePeligrosidad() = 
       if (!cosasContenidas.isEmpty()) self.cosaContenidaMasPeligrosa().nivelDePeligrosidad() else 0
    method cosaContenidaMasPeligrosa() = cosasContenidas.max({c => c.nivelDePeligrosidad()})
    method meterElementos(listaDeElementos) {cosasContenidas.addAll(listaDeElementos)}
}

object residuos{
    var property peso = 10
    method nivelDePeligrosidad() = 200
}

object embalaje{
    var cosaQueEnvuelve = residuos
    method peso() = cosaQueEnvuelve.peso()
    method nivelDePeligrosidad() = cosaQueEnvuelve.nivelDePeligrosidad() / 2
    method cambiarLoQueEnvuelve(nuevaCosa){
        cosaQueEnvuelve = nuevaCosa
    }
}