import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

const botonEquipoHistoria = BotonTallerJurasico(
  etiqueta: 'Ordena la historia',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.pteranodon,
  reto: Reto(
    titulo: 'Ordena la historia',
    consigna: 'Escucha la historia y ordena las tarjetas como la escuchaste.',
    // Pantalla 1: audio de las instrucciones
    audioConsigna: 'assets/audio/indicaciones/Instrucciones.mp3',
    pista: 'Piensa qué pasó primero en la historia.',
    audioPista: 'assets/audio/pistas/No_te_rindas.mp3',
  ),
  construirActividad: construirEquipoHistoria,
);

// Una llave por partida: así el tablero conserva su estado cuando la base
// lo mueve de lugar al pausar. Sin ella, la pantalla reinicia en la 1.
final _llaves = Expando<GlobalKey<_TableroHistoriaState>>();

Widget construirEquipoHistoria(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  final llave = _llaves[actividad] ??= GlobalKey<_TableroHistoriaState>();
  return TableroHistoria(key: llave, actividad: actividad, piezas: piezas);
}

class Escena {
  final String imagen;
  final String resumen; // frase corta, se usa en la pista
  const Escena(this.imagen, this.resumen);
}

class TableroHistoria extends StatefulWidget {
  final ControlActividad actividad;
  final ComponentesActividad piezas;

  const TableroHistoria({
    super.key,
    required this.actividad,
    required this.piezas,
  });

  @override
  State<TableroHistoria> createState() => _TableroHistoriaState();
}

class _TableroHistoriaState extends State<TableroHistoria> {
  // Orden CORRECTO de la historia
  static const _correcto = [
    Escena('assets/images/characters/Tarjeta_01.png',
        'Leo dejó su tarea para el final y cometió errores.'),
    Escena('assets/images/characters/Tarjeta_02.png',
        'Al día siguiente avanzó un poco cada día y todo fue más fácil.'),
    Escena('assets/images/characters/Tarjeta_03.png',
        'Desde entonces hace primero una parte y luego juega sin apuros.'),
    Escena('assets/images/characters/Tarjeta_04.png',
        'Así aprende que organizar su tiempo le da mejores resultados.'),
  ];

  // Pantalla 2: audio del cuento
  static const _audioHistoria = 'assets/audio/eventos/Cuento.mp3';

  // Audios y mensajes
  static const _audioReintento =
      'assets/audio/reintentos/Tu_puedes.mp3';
  static const _audioVictoria =
      'assets/audio/victorias/Felicidades.mp3';
  static const _mensajeReintento = 'Casi lo logras. ¡Inténtalo otra vez!';
  static const _mensajeVictoria = '¡Muy bien! Ordenaste la historia.';

  // Texto del botón de la pantalla principal (pantalla 1) que pasa a la de tarjetas (pantalla 2)
  static const _textoBotonInicio = 'Ya escuché las instrucciones';

  late List<Escena> _tarjetas;
  bool _mostrarTarjetas = false;
  Set<int>? _bien; // posiciones correctas tras comprobar (null = sin comprobar)

  @override
  void initState() {
    super.initState();
    _barajar();
  }

  bool _estaOrdenado() {
    for (int i = 0; i < _correcto.length; i++) {
      if (_tarjetas[i] != _correcto[i]) return false;
    }
    return true;
  }

  void _barajar() {
    _tarjetas = [..._correcto];
    do {
      _tarjetas.shuffle();
    } while (_estaOrdenado());
  }

  void _comprobar() {
    if (!widget.actividad.jugando) return;

    final bien = <int>{};
    int? primerError;
    for (int i = 0; i < _correcto.length; i++) {
      if (_tarjetas[i] == _correcto[i]) {
        bien.add(i);
      } else {
        primerError ??= i;
      }
    }
    setState(() => _bien = bien);

    if (primerError == null) {
      // ¡Minijuego completado!
      widget.actividad.ganar(
        mensaje: _mensajeVictoria,
        audio: _audioVictoria,
      );
      return;
    }

    // Mensaje de ánimo y audio
    widget.actividad.error(
      mensaje: _mensajeReintento,
      audio: _audioReintento,
    );

    final texto = primerError == 0
        ? 'Pista: piensa con qué empezó la historia.'
        : 'Pista: antes pasó esto: ${_correcto[primerError - 1].resumen}';
    widget.actividad.pista(texto: texto);
  }

  Widget _panel({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0D0), 
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8D5B0), width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  // Pista + mensaje dentro de un panel crema. Solo aparece si hay texto.
  Widget _mensajesConFondo() {
    final hayPista =
        widget.actividad.jugando && widget.piezas.pistaEscrita != null;
    final hayMensaje = widget.piezas.mensaje != null;

    Widget contenido;
    if (!hayPista && !hayMensaje) {
      contenido = const SizedBox.shrink();
    } else {
      contenido = _panel(
        child: DefaultTextStyle.merge(
          textAlign: TextAlign.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.piezas
                  .pista(animar: true, visible: widget.actividad.jugando),
              if (hayPista && hayMensaje) const SizedBox(height: 6),
              widget.piezas.respuesta(animar: true),
            ],
          ),
        ),
      );
    }

    return AnimatedSize(
      duration: const Duration(milliseconds: 180),
      child: contenido,
    );
  }

  bool get _puedeSonar =>
      widget.actividad.jugando && !widget.piezas.audio.silenciado;

  void _reproducirHistoria() {
    widget.piezas.audio.reproducirLinea(_audioHistoria).catchError((_) {});
  }

  // Pantalla de tarjetas: al tocarlo reproduce la historia en vez de las instrucciones.
  Widget _botonHistoria(double tamano) {
    return Tooltip(
      message: 'Repetir historia',
      child: MouseRegion(
        cursor:
            _puedeSonar ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _puedeSonar ? _reproducirHistoria : null,
          child: IgnorePointer(
            child: widget.piezas.botonAudio(tamano: tamano),
          ),
        ),
      ),
    );
  }

  Widget _pantallaEscucha() {
    return Column(
      children: [
        _panel(
          child: Row(
            children: [
              widget.piezas.sprite(ancho: 80, alto: 100),
              const SizedBox(width: 12),
              Expanded(child: widget.piezas.consigna()),
            ],
          ),
        ),
        const Spacer(),
        widget.piezas.botonAudio(tamano: 56), // repite las instrucciones
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () {
            widget.piezas.audio.detener(); // corta las instrucciones
            setState(() => _mostrarTarjetas = true);
            _reproducirHistoria(); // la historia suena al entrar a la pantalla de tarjetas
          },
          child: const Text(_textoBotonInicio),
        ),
        const Spacer(),
      ],
    );
  }

  Widget _tarjeta(int i, double ancho) {
    final escena = _tarjetas[i];
    Color borde = Colors.white;
    if (_bien != null) {
      borde = _bien!.contains(i) ? Colors.green : Colors.orange;
    }

    return ReorderableDragStartListener(
      key: ValueKey(escena.imagen),
      index: i,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: SizedBox(
          width: ancho,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borde, width: 4),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(escena.imagen, fit: BoxFit.cover),
              ),
              Positioned(
                top: 6,
                left: 6,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.white,
                  child: Text(
                    '${i + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pantallaTarjetas() {
    return Column(
      children: [
        _panel(
          child: Row(
            children: [
              widget.piezas.sprite(ancho: 80, alto: 100),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    widget.piezas.consigna(),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _botonHistoria(44),
                        widget.piezas.botonPista(tamano: 44),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: LayoutBuilder(
            builder: (context, c) {
              final n = _tarjetas.length;
              final ancho =
                  ((c.maxWidth - 8 * n) / n).clamp(80.0, 200.0).toDouble();
              final alto = ancho / 0.75; // proporción de imágenes (ancho/alto)
              return Center(
                child: SizedBox(
                  width: (ancho + 8) * n,
                  height: alto,
                  child: ReorderableListView.builder(
                    scrollDirection: Axis.horizontal,
                    buildDefaultDragHandles: false,
                    itemCount: n,
                    onReorderItem: (viejo, nuevo) {
                      if (!widget.actividad.jugando) return;
                      setState(() {
                        final t = _tarjetas.removeAt(viejo);
                        _tarjetas.insert(nuevo, t);
                        _bien = null; // borra las marcas al mover
                      });
                    },
                    itemBuilder: (context, i) => _tarjeta(i, ancho),
                  ),
                ),
              );
            },
          ),
        ),
        _mensajesConFondo(),
        const SizedBox(height: 8),
        if (widget.actividad.ronda.completada)
          widget.piezas.botonContinuar()
        else
          FilledButton(
            onPressed: _comprobar,
            child: const Text('Comprobar'),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: _mostrarTarjetas ? _pantallaTarjetas() : _pantallaEscucha(),
    );
  }
}
