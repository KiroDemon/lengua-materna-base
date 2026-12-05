enum ResultadoIntento { reintento, avance, retoCompletado }

class Intento {
  const Intento(this.resultado, this.tiempoActivo);

  final ResultadoIntento resultado;
  final Duration tiempoActivo;
}

/// Guarda el progreso de un reto en memoria por el tiempo que dure la ronda.
class Ronda {
  final Stopwatch _reloj = Stopwatch()..start();
  final List<Intento> _intentos = [];
  int _pistasMostradas = 0;
  bool _pausada = false;
  bool _completada = false;
  bool _cerrada = false;

  List<Intento> get intentos => List.unmodifiable(_intentos);
  int get pistasMostradas => _pistasMostradas;
  Duration get tiempoActivo => _reloj.elapsed;
  bool get pausada => _pausada;
  bool get completada => _completada;

  bool get _enCurso => !_pausada && !_completada && !_cerrada;

  bool registrarIntento(ResultadoIntento resultado) {
    if (!_enCurso) return false;
    _intentos.add(Intento(resultado, tiempoActivo));
    if (resultado == ResultadoIntento.retoCompletado) {
      _completada = true;
      _reloj.stop();
    }
    return true;
  }

  void registrarPista() {
    if (_enCurso) _pistasMostradas++;
  }

  void pausar() {
    if (!_enCurso) return;
    _pausada = true;
    _reloj.stop();
  }

  void reanudar() {
    if (!_pausada || _cerrada) return;
    _pausada = false;
    _reloj.start();
  }

  void cerrar() {
    _cerrada = true;
    _reloj.stop();
  }
}
