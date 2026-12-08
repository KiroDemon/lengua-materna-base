import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Reproduce una pista a la vez para mantener clara la voz del dinosaurio.
class ServicioAudio {
  ServicioAudio({
    this.audioConsigna,
    this.audioAcierto = _aciertoIncluido,
    this.audioReintento = _reintentoIncluido,
  }) {
    _reproductor.audioCache = AudioCache(prefix: '');
    _estados = _reproductor.onPlayerStateChanged.listen(
      (_) => _actualizarVoz(),
    );
  }

  static const _prefijoPaquete = 'packages/lengua_materna_base/';
  static const _aciertoIncluido =
      '${_prefijoPaquete}assets/audio/sfx/acierto.wav';
  static const _reintentoIncluido =
      '${_prefijoPaquete}assets/audio/reintentos/reintento.wav';

  // Conserva las rutas incluidas que pudieron guardar otros juegos.
  static const _rutasAnteriores = {
    '${_prefijoPaquete}assets/audio/acierto.wav': _aciertoIncluido,
    '${_prefijoPaquete}assets/audio/reintento.wav': _reintentoIncluido,
  };
  static final _manifiesto = AssetManifest.loadFromAssetBundle(rootBundle);

  final String? audioConsigna;
  final String audioAcierto;
  final String audioReintento;
  final AudioPlayer _reproductor = AudioPlayer();
  final _hablando = ValueNotifier(false);
  late final StreamSubscription<PlayerState> _estados;
  bool _reproduceVoz = false;

  ValueListenable<bool> get hablando => _hablando;

  void _actualizarVoz() {
    if (_cerrado) return;
    _hablando.value =
        _reproduceVoz &&
        !_silenciado &&
        _reproductor.state == PlayerState.playing;
  }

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
    _actualizarVoz();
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

  bool get _usaAciertoIncluido =>
      (_rutasAnteriores[audioAcierto] ?? audioAcierto) == _aciertoIncluido;

  Future<void> reproducirAcierto() =>
      _reproducir(audioAcierto, voz: !_usaAciertoIncluido);
  Future<void> reproducirReintento() => reproducirLinea(audioReintento);

  Future<void> reproducirAvance() => reproducirLinea(
    _usaAciertoIncluido
        ? '${_prefijoPaquete}assets/audio/aciertos/sigue_asi.mp3'
        : audioAcierto,
  );

  Future<void> reproducirVictoria() => reproducirLinea(
    '${_prefijoPaquete}assets/audio/victorias/reto_completado.mp3',
  );

  /// Reproduce desde el inicio un archivo incluido en los assets del juego.
  Future<void> reproducirLinea(String archivo) =>
      _reproducir(archivo, voz: true);

  /// Reproduce una línea con el mismo reproductor y espera a que termine.
  Future<void> reproducirLineaYEsperar(String archivo) =>
      _reproducir(archivo, voz: true, esperarFinal: true);

  Future<void> reproducirEfecto(String archivo) =>
      _reproducir(archivo, voz: false);

  Future<void> _reproducir(
    String archivo, {
    required bool voz,
    bool esperarFinal = false,
  }) async {
    if (_silenciado) return;
    final revision = _revisionSonido;
    await _encolar(() async {
      if (revision != _revisionSonido) return;
      await _detenerPista();
      final ruta = await _rutaRecurso(archivo);
      if (revision == _revisionSonido) {
        final termino = esperarFinal
            ? _reproductor.onPlayerComplete.first.timeout(
                const Duration(seconds: 30),
              )
            : null;
        _reproduceVoz = voz;
        await _reproductor.play(AssetSource(ruta));
        _actualizarVoz();
        if (termino != null) {
          try {
            await termino;
          } on TimeoutException {
            // No dejar bloqueada la navegación si se detiene la reproducción.
          }
        }
      }
    });
  }

  // La misma base también se ejecuta como aplicación en su propio proyecto.
  Future<String> _rutaRecurso(String archivo) async {
    archivo = _rutasAnteriores[archivo] ?? archivo;
    if (!archivo.startsWith(_prefijoPaquete)) return archivo;
    final recursos = (await _manifiesto).listAssets();
    if (recursos.contains(archivo)) return archivo;
    final rutaLocal = archivo.substring(_prefijoPaquete.length);
    return recursos.contains(rutaLocal) ? rutaLocal : archivo;
  }

  /// Carga archivos en la misma caché que se usa durante la reproducción.
  Future<void> precargar(Iterable<String> archivos) async {
    final rutas = await Future.wait(archivos.toSet().map(_rutaRecurso));
    await _reproductor.audioCache.loadAll(rutas);
  }

  Future<void> detener() => _encolar(_detenerPista);

  Future<void> _detenerPista() {
    _pausado = false;
    _reproduceVoz = false;
    _actualizarVoz();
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
    _pendiente = _pendiente.then((_) async {
      await _estados.cancel();
      _hablando.dispose();
      await _reproductor.dispose();
    });
    return _pendiente;
  }
}
