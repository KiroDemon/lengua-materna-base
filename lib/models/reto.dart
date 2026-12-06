/// Indicaciones que comparte cualquier juego de Lengua Materna.
class Reto {
  const Reto({
    required this.titulo,
    required this.consigna,
    required this.audioConsigna,
    required this.pista,
    this.audioPista,
    this.audioReintento,
    this.audioVictoria,
  });

  final String titulo;
  final String consigna;

  /// Ruta completa del archivo declarado como asset por el juego.
  final String audioConsigna;
  final String pista;

  /// Grabación opcional de la pista que el niño puede escuchar.
  final String? audioPista;

  /// Frase opcional para animar al niño a volver a intentar.
  final String? audioReintento;

  /// Grabación opcional que se reproduce al completar este reto.
  final String? audioVictoria;
}
