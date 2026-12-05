import 'package:flutter_test/flutter_test.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

void main() {
  test(
    'un error permite seguir y un acierto parcial mantiene abierta la ronda',
    () {
      final ronda = Ronda();

      expect(ronda.registrarIntento(ResultadoIntento.reintento), isTrue);
      ronda.registrarPista();
      expect(ronda.completada, isFalse);

      expect(ronda.registrarIntento(ResultadoIntento.avance), isTrue);
      expect(ronda.completada, isFalse);

      expect(ronda.registrarIntento(ResultadoIntento.retoCompletado), isTrue);
      expect(ronda.completada, isTrue);
      expect(ronda.registrarIntento(ResultadoIntento.retoCompletado), isFalse);
      expect(ronda.pistasMostradas, 1);
      expect(ronda.intentos.map((intento) => intento.resultado), [
        ResultadoIntento.reintento,
        ResultadoIntento.avance,
        ResultadoIntento.retoCompletado,
      ]);
    },
  );

  test(
    'la pausa detiene el tiempo y suspende el registro de intentos',
    () async {
      final ronda = Ronda()..pausar();
      final tiempoEnPausa = ronda.tiempoActivo;

      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(ronda.tiempoActivo, tiempoEnPausa);
      expect(ronda.registrarIntento(ResultadoIntento.reintento), isFalse);
      ronda.registrarPista();
      expect(ronda.pistasMostradas, 0);

      ronda.reanudar();
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(ronda.tiempoActivo, greaterThan(tiempoEnPausa));
      expect(ronda.registrarIntento(ResultadoIntento.avance), isTrue);
      ronda.cerrar();
      expect(ronda.registrarIntento(ResultadoIntento.avance), isFalse);
    },
  );
}
