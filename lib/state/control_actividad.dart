import 'ronda.dart';

typedef ResponderActividad =
    void Function(ResultadoIntento resultado, {String? mensaje, String? audio});

typedef MostrarPistaActividad = void Function({String? texto, String? audio});

/// El juego puede conservar este control y usarlo desde sus eventos.
class ControlActividad {
  const ControlActividad({
    required this.ronda,
    required ResponderActividad responder,
    required this.pista,
    required this.escucharConsigna,
    required this.continuar,
  }) : _responder = responder;

  final Ronda ronda;
  final ResponderActividad _responder;
  final MostrarPistaActividad pista;
  final void Function() escucharConsigna;
  final void Function() continuar;

  bool get jugando => ronda.enCurso;

  void error({String? mensaje, String? audio}) =>
      _responder(ResultadoIntento.reintento, mensaje: mensaje, audio: audio);

  void acierto({String? mensaje, String? audio}) =>
      _responder(ResultadoIntento.avance, mensaje: mensaje, audio: audio);

  void ganar({String? mensaje, String? audio}) => _responder(
    ResultadoIntento.retoCompletado,
    mensaje: mensaje,
    audio: audio,
  );
}
