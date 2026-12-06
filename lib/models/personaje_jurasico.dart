/// Cada personaje tiene una pose normal y otra para cuando suena la voz.
enum PersonajeJurasico {
  triceratops('Triceratops'),
  pteranodon('Pteranodón'),
  espinosaurio('Espinosaurio'),
  cuidadora('Cuidadora'),
  rex('T. rex'),
  parasaurolophus('Parasaurolophus'),
  raptor('Raptor');

  const PersonajeJurasico(this.nombre);

  final String nombre;

  SpriteGuia sprite({String? paquete}) {
    const carpeta = 'assets/images/characters';
    return SpriteGuia(
      normal: this == triceratops
          ? '$carpeta/dinosaurio_guia.png'
          : '$carpeta/${name}_normal.png',
      hablando: '$carpeta/${name}_hablando.png',
      paquete: paquete,
    );
  }
}

class SpriteGuia {
  const SpriteGuia({
    required this.normal,
    required this.hablando,
    this.paquete,
  });

  final String normal;
  final String hablando;
  final String? paquete;
}
