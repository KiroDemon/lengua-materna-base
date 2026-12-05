/// Indicaciones que comparte cualquier juego de Lengua Materna.
class Reto {
  const Reto({
    required this.titulo,
    required this.consigna,
    required this.audioConsigna,
    required this.pista,
  });

  final String titulo;
  final String consigna;

  /// Ruta completa del archivo declarado como asset por el juego.
  final String audioConsigna;
  final String pista;
}
