import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

/// Reproduce una pista a la vez para mantener clara la voz del dinosaurio.
class ServicioAudio {
  ServicioAudio({
    this.audioConsigna,
    this.audioAcierto = 'packages/lengua_materna_base/assets/audio/acierto.wav',
    this.audioReintento =
        'packages/lengua_materna_base/assets/audio/reintento.wav',
  }) {
    _reproductor.audioCache = AudioCache(prefix: '');
  }

  static const _prefijoPaquete = 'packages/lengua_materna_base/';
  static final _manifiesto = AssetManifest.loadFromAssetBundle(rootBundle);

  final String? audioConsigna;
  final String audioAcierto;
  final String audioReintento;
  final AudioPlayer _reproductor = AudioPlayer();
  Future<void> _pendiente = Future<void>.value();
  bool _pausado = false;
  bool _cerrado = false;
  bool _silenciado = false;
  int _revisionSonido = 0;

  bool get silenciado => _silenciado;

  /// Al silenciar, detiene la grabación actual y descarta las pendientes.
  Future<void> cambiarSilencio(bool silenciado) async {
    if (_cerrado || _silenciado == silenciado) return;
    _silenciado = silenciado;
    if (!silenciado) return;
    _revisionSonido++;
    await detener();
  }

  /// Inicia la misma consigna desde el principio cada vez que se llama.
  Future<void> reproducirConsigna() async {
    final archivo = audioConsigna;
    if (archivo == null) {
      throw StateError('Configura audioConsigna o llama a reproducirLinea.');
    }
    await reproducirLinea(archivo);
  }

  Future<void> reproducirAcierto() => reproducirLinea(audioAcierto);
  Future<void> reproducirReintento() => reproducirLinea(audioReintento);

  /// Reproduce desde el inicio un archivo incluido en los assets del juego.
  Future<void> reproducirLinea(String archivo) async {
    if (_silenciado) return;
    final revision = _revisionSonido;
    await _encolar(() async {
      if (revision != _revisionSonido) return;
      await _detenerPista();
      final ruta = await _rutaRecurso(archivo);
      if (revision == _revisionSonido) {
        await _reproductor.play(AssetSource(ruta));
      }
    });
  }

  // La misma base también se ejecuta como aplicación en su propio proyecto.
  Future<String> _rutaRecurso(String archivo) async {
    if (!archivo.startsWith(_prefijoPaquete)) return archivo;
    final recursos = (await _manifiesto).listAssets();
    if (recursos.contains(archivo)) return archivo;
    final rutaLocal = archivo.substring(_prefijoPaquete.length);
    return recursos.contains(rutaLocal) ? rutaLocal : archivo;
  }

  Future<void> detener() => _encolar(_detenerPista);

  Future<void> _detenerPista() {
    _pausado = false;
    return _reproductor.stop();
  }

  Future<void> pausar() => _encolar(() async {
    if (_reproductor.state != PlayerState.playing) return;
    await _reproductor.pause();
    _pausado = true;
  });

  Future<void> reanudar() => _encolar(() async {
    if (_silenciado || !_pausado) return;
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
