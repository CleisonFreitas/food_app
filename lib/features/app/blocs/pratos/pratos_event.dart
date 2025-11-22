abstract class PratosEvent {}

class BuscarPratosEvent extends PratosEvent {
  final String? termoDePesquisa;

  BuscarPratosEvent(this.termoDePesquisa);
}