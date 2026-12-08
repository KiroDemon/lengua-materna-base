import '../state/ronda.dart';
import 'personaje_jurasico.dart';

class DialogoGuia {
  const DialogoGuia(this.texto, this.audio);

  final String texto;
  final String audio;
}

class DialogosGuia {
  const DialogosGuia({
    required this.reintento,
    required this.acierto,
    required this.victoria,
  });

  final DialogoGuia reintento;
  final DialogoGuia acierto;
  final DialogoGuia victoria;

  DialogoGuia para(ResultadoIntento resultado) => switch (resultado) {
    ResultadoIntento.reintento => reintento,
    ResultadoIntento.avance => acierto,
    ResultadoIntento.retoCompletado => victoria,
  };
}

extension DialogosPersonaje on PersonajeJurasico {
  DialogosGuia dialogos({String? paquete}) {
    final (reintento, acierto, victoria) = switch (this) {
      PersonajeJurasico.triceratops => (
        'Vamos despacio. ¡Puedes intentarlo otra vez!',
        '¡Muy bien! Sigue así.',
        '¡Lo lograste! Terminaste el reto.',
      ),
      PersonajeJurasico.pteranodon => (
        '¡Intenta de nuevo! Mira bien las opciones.',
        '¡A volar! Esa es la respuesta.',
        '¡Llegamos a la meta! Completaste el reto.',
      ),
      PersonajeJurasico.espinosaurio => (
        'Tómate tu tiempo. Prueba otra vez.',
        '¡Acertaste! Vas muy bien.',
        '¡Lo conseguiste! Terminaste el reto.',
      ),
      PersonajeJurasico.cuidadora => (
        'Está bien. Puedes usar la pista y probar de nuevo.',
        '¡Excelente! Esa es la respuesta.',
        '¡Felicidades! Completaste la actividad.',
      ),
      PersonajeJurasico.rex => (
        'Respira y prueba otra opción. ¡Tú puedes!',
        '¡Qué gran acierto!',
        '¡Rugido de victoria! Completaste el reto.',
      ),
      PersonajeJurasico.parasaurolophus => (
        'Puedes intentarlo otra vez. Escucha con calma.',
        '¡Bien hecho! Encontraste la respuesta.',
        '¡Terminaste! Qué bien lo hiciste.',
      ),
      PersonajeJurasico.raptor => (
        '¡Casi! Piensa un poco y vuelve a intentar.',
        '¡Eso es! Sigue explorando.',
        '¡Misión cumplida! Terminaste el reto.',
      ),
    };
    final base = paquete == null
        ? 'assets/audio'
        : 'packages/$paquete/assets/audio';
    return DialogosGuia(
      reintento: DialogoGuia(reintento, '$base/reintentos/$name.mp3'),
      acierto: DialogoGuia(acierto, '$base/aciertos/$name.mp3'),
      victoria: DialogoGuia(victoria, '$base/victorias/$name.mp3'),
    );
  }
}
