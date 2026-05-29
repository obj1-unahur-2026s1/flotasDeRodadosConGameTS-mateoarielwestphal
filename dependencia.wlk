class Dependencia {
  const empleados
  const rodados = []
  const pedidos = []

  method agregarRodado(rodado) {
    rodados.add(rodado)
  } 

  method cantidad() = rodados.size() 

  method quitarRodado(rodado) {
    rodados.remove(rodado)
  }

  method agregarPedido(pedido) {
    pedidos.add(pedido)
  }

  method quitarPedido(pedido) {
    pedidos.remove(pedido)
  }

  method pesoTotalFlota() = rodados.sum({rodado => rodado.peso()})

  method estaBienEquipada() = self.cantidad() >= 3 and rodados.all({rodado => rodado.velocidadMaxima() >= 100})

  method capacidadTotalEnColor(color) = self.rodadosDeColor(color).sum({rodado => rodado.capacidad()}) 

  method rodadosDeColor(color) = rodados.filter({rodado => rodado.color() == color})

  method colorDelRodadoMasRapido() = rodados.max({rodado => rodado.velocidadMaxima()}).color()

  method capacidadTotalDeRodados() = rodados.sum({rodado => rodado.capacidad()})

  method capacidadFaltante() = empleados - self.capacidadTotalDeRodados()

  method esGrande() = empleados >= 40 and self.cantidad() >= 5     

  method totalPasajerosPedidos() = pedidos.sum({pedido => pedido.cantidadPasajeros()})

  method tieneColorIncompatiblePedidos(color) = pedidos.all({pedido => pedido.coloresIncompatibles().contains(color)})

  method relajarPedidos() {
    pedidos.forEach({pedido => pedido.relajar()})
  } 
}