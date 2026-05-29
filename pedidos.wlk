class Pedido {
  const distanciaARecorrer
  var tiempoMaximo
  const cantidadPasajeros
  const coloresIncompatibles = []

   method coloresIncompatibles() = coloresIncompatibles  
   method cantidadPasajeros() = cantidadPasajeros  
   method velocidadRequerida() = distanciaARecorrer / tiempoMaximo
   method puedeSatisfacerPedido(auto) = (auto.velocidadMaxima() - self.velocidadRequerida()).abs() >= 10 and self.autoTieneCapacidadDePedido(auto) and self.autoNoTieneColorIncompatible(auto)
   method autoTieneCapacidadDePedido(auto) = auto.capacidad() >= cantidadPasajeros
   method autoNoTieneColorIncompatible(auto) = not coloresIncompatibles.contains(auto.color())

   method acelerar() {
     tiempoMaximo -= 1 
   }

   method relajar() {
     tiempoMaximo += 1 
   }     
}