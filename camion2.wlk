object camion {
    //PARTE 1:
    const cosasCargadas = []

    method cargarCosa(cosa) {
      cosasCargadas.add(cosa)
      cosa.consecuenciaDeLaCarga()
    }
    method descargarCosa(cosa){cosasCargadas.remove(cosa)}
    method cargarCosas(listaDeCosas){
     listaDeCosas.forEach({c => self.cargarCosa(c)})
    }
    method peso() = 1000 + cosasCargadas.sum({c => c.peso()})
    method todosLosPesosSonPares() = cosasCargadas.all({c => c.peso().even()})
    method hayAlgunaCargaQuePesa(valor) = cosasCargadas.any({c => c.peso() == valor})
    method primerCargaQTieneNivelDPeligrosidadIgualA(peligrosidad) = 
         cosasCargadas.findOrDefault({c => c.nivelDePeligrosidad() == peligrosidad}, "No hay cosa")
    
    method cosasQSuperanXNivelDePeligrosidad(peligrosidad) = cosasCargadas.filter({c => c.nivelDePeligrosidad() > peligrosidad})
    method cosasQueSuperanPeligrosidadDe(cosa) =
         self.cosasQSuperanXNivelDePeligrosidad(cosa.nivelDePeligrosidad())
    method estaExcedidoDePeso() = self.peso() > 2500
    method puedeCircularEnRuta(nivelMaximo){
        return !self.estaExcedidoDePeso() and self.cosasQSuperanXNivelDePeligrosidad(nivelMaximo).isEmpty()
           //Se usa isEmpty porque queremos que este vacio para circular en la ruta.
    }  


    //AGREGADOS AL CAMION:
    method algunaCargaPesaEntre(min,max) = cosasCargadas.any({c => c.peso().between(min,max)})
    method cargaMasPesada() = cosasCargadas.max({c => c.peso()})

    method cantidadTotalDeBultos() = cosasCargadas.sum({c => c.bultos()})
}



