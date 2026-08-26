
//jugadora
object luisa {
    var personajeActivo = mario

    method personajeActivo() = personajeActivo

    method cambiarJugador(unPersonaje) {
        personajeActivo = unPersonaje 
    }

    method aparece(unElemento) {
        personajeActivo.encontrar(unElemento)    
      
    }
}


//guerrero
object floki {
    var arma = ballesta

        method arma() = arma

        method cambiarArma(nuevaArma) {
            arma = nuevaArma
          
        } 

        method encontrar(elemento) {
            if (arma.estaCargada()){
                elemento.recibirAtaque(arma.potencia())
                arma.usarArma()
            }
        }

}


//trabajador
object mario {
    var valorRecolectado         = 0
    var ultimoElementoEncontrado = aurora    
        
        method valorRecolectado() = valorRecolectado
        method estaFeliz()        = valorRecolectado >= 50 || ultimoElementoEncontrado.altura() >= 10
        
        method encontrar(elemento) {
            valorRecolectado = valorRecolectado + elemento.otorgarValor()
            elemento.recibirTrabajo()
            ultimoElementoEncontrado = elemento
          
        }


}
  



//armas
object ballesta {
    var flechas = 10
    
        method flechas()     = flechas
        method potencia()    = 4
        method estaCargada() = flechas > 0

        method usarArma() {
            flechas = flechas - 1
          
        }
}

object jabalina {
    var estaCargada = true
    
        method estaCargada() = estaCargada
        method potencia()    = 30
        
        method usarArma() {
            estaCargada = false
        }
  
}

//castillo
object castillo {
    var nivelDeDefensa = 150

        method altura()         = 20
        method nivelDeDefensa() = nivelDeDefensa

        method recibirAtaque(potencia){
            nivelDeDefensa = (nivelDeDefensa - potencia).max(0)
        } 
          
        method otorgarValor()   = nivelDeDefensa / 5

        method recibirTrabajo(){
           nivelDeDefensa = (nivelDeDefensa + 20).min(200) 
        }  
        
        

}


//vaca
object aurora {
    var estaViva = true

        method altura()       = 1
        method estaViva()     = estaViva
        method otorgarValor() = 15

        method recibirAtaque(potencia) {
            if (potencia >= 10){
                estaViva = false
            }
          
        }

        method recibirTrabajo() {
          
        }

}


//arbol
object tipa {
    var altura = 8
        
        method altura()       = altura
        method otorgarValor() = altura * 2

        method recibirTrabajo() {
            altura = altura + 1
          
        }
        method recibirAtaque(potencia){

        } 
    
}