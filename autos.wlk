import motores.*
import interior.*
class Corsa {
  const color 
  method capacidad() = 4 
  method velocidadMaxima() = 150 
  method peso() = 1300
  method color() = color    
}

class Kwid {
  const tieneTanque

  method capacidad(){
    if(not tieneTanque){
        return 4 
    }
    else{
        return 3 
    }
  }  

  method velocidadMaxima() {
    if(tieneTanque){
        return 120 
    }
    else{
        return 110 
    }
  }

  method peso() {
    if(tieneTanque){
        return 1200 + 150 
    }
    else{
        return 1200 
    }
  }

  method color() = "azul" 
}

object trafic {
  var interiorActual = comodo 
  var motorActual = pulenta 

  method cambiarInterior(interior) {
    interiorActual = interior
  }

  method cambiarMotor(motor) {
    motorActual = motor
  }

  method capacidad() = interiorActual.capacidad()
  method velocidadMaxima() = motorActual.velocidadMaxima()
  method peso() = 4000 + interiorActual.peso() + motorActual.peso()
  method color() = "blanco"    
}

class Especial {
  const capacidad 
  const peso
  const velocidadMaxima
  const color 

  method capacidad() = capacidad
  method peso() = peso
  method velocidadMaxima() = velocidadMaxima
  method color() = color    
}

