import 'package:audioplayers/audioplayers.dart';

/// Reproduce una pista a la vez para mantener clara la voz del dinosaurio.
class ServicioAudio {
  ServicioAudio({
    required this.audioConsigna,
    this.audioAcierto = 'packages/lengua_materna_base/assets/audio/acierto.wav',
    this.audioReintento =
        'packages/lengua_materna_base/assets/audio/reintento.wav',
  }) {
    _reproductor.audioCache = AudioCache(prefix: '');
  }

  final String audioConsigna;
  final String audioAcierto;
  final String audioReintento;
  final AudioPlayer _reproductor = AudioPlayer();
  Future<void> _pendiente = Future<void>.value();
  bool _pausado = false;
  bool _cerrado = false;

  /// Inicia la misma consigna desde el principio cada vez que se llama.
  Future<void> reproducirConsigna() => _reproducir(audioConsigna);
  Future<void> reproducirAcierto() => _reproducir(audioAcierto);
  Future<void> reproducirReintento() => _reproducir(audioReintento);

  Future<void> _reproducir(String archivo) => _encolar(() async {
    _pausado = false;
    await _reproductor.stop();
    await _reproductor.play(AssetSource(archivo));
  });

  Future<void> pausar() => _encolar(() async {
    if (_reproductor.state != PlayerState.playing) return;
    await _reproductor.pause();
    _pausado = true;
  });

  Future<void> reanudar() => _encolar(() async {
    if (!_pausado) return;
    _pausado = false;
    await _reproductor.resume();
  });

  // Atiende los botones en orden, incluso cuando se tocan muy rápido.
  Future<void> _encolar(Future<void> Function() accion) {
    if (_cerrado) return _pendiente;
    final operacion = _pendiente.then((_) async {
      if (!_cerrado) await accion();
    });
    _pendiente = operacion.catchError((Object _) {});
    return operacion;
  }

  Future<void> cerrar() {
    if (_cerrado) return _pendiente;
    _cerrado = true;
    _pendiente = _pendiente.then((_) => _reproductor.dispose());
    return _pendiente;
  }
}
