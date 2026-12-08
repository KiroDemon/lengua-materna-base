import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

// 1. BOTÓN QUE SE AGREGARÁ AL MENÚ PRINCIPAL
const botonEquipo2Rimas = BotonTallerJurasico(
  etiqueta: '¡Vamos a Rimar!',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.rex,
  reto: Reto(
    titulo: '¡Vamos a Rimar!',
    consigna: 'Encuentra las palabras que tienen sonidos finales iguales.',
    audioConsigna: 'assets/audio/indicaciones/equipo_2_consigna.mp3',
    pista: 'Escucha cómo terminan las palabras: ca-SA, ta-ZA.',
  ),
  construirActividad: construirEquipo2Rimas,
);

// 2. CONECTOR CON EL TABLERO DEL TALLER
Widget construirEquipo2Rimas(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  return _TableroRimasEquipo2(actividad: actividad, piezas: piezas);
}

// 3. LÓGICA Y DISEÑO DE LAS 3 RONDAS
class _TableroRimasEquipo2 extends StatefulWidget {
  final ControlActividad actividad;
  final ComponentesActividad piezas;

  const _TableroRimasEquipo2({required this.actividad, required this.piezas});

  @override
  State<_TableroRimasEquipo2> createState() => _TableroRimasEquipo2State();
}

class _TableroRimasEquipo2State extends State<_TableroRimasEquipo2> {
  int rondaActual = 1; // 1, 2 o 3
  List<String> seleccionadasRonda3 =
      []; // Guarda las 2 palabras elegidas en la ronda 3
  bool mostrarPista = false;

  @override
  void initState() {
    super.initState();
    // Ajusta los milisegundos según cuánto dure equipo_2_consigna.mp3
    Future.delayed(const Duration(milliseconds: 22000), () {
      if (mounted && widget.actividad.jugando && rondaActual == 1) {
        widget.piezas.audio.reproducirLinea(
          'assets/audio/indicaciones/equipo_2_intro_r1.mp3',
        );
      }
    });
  }

  // Texto de la pista según la ronda actual
  String get pistaRonda {
    if (rondaActual == 1) {
      return 'Escucha cómo terminan: ca-SA y ta-ZA suenan igual.';
    }
    if (rondaActual == 2) {
      return 'Busca una palabra que termine en -OL, como carac-OL.';
    }
    return 'Dos animales de granja tienen nombres que riman entre sí.';
  }

  String get audioPistaRonda {
    if (rondaActual == 1) {
      return 'assets/audio/pistas/rimas_audio_pista_r1.mp3';
    }
    if (rondaActual == 2) {
      return 'assets/audio/pistas/rimas_audio_pista_r2.mp3';
    }
    return 'assets/audio/pistas/rimas_audio_pista_r3.mp3';
  }

  // Datos de cada ronda
  String get palabraModelo {
    if (rondaActual == 1) return 'CASA';
    if (rondaActual == 2) return 'SOL';
    return ''; // En la ronda 3 no hay palabra modelo superior
  }

  String get instruccionRonda {
    if (rondaActual == 1) return 'Ronda 1: Toca la palabra que rima con CASA';
    if (rondaActual == 2) return 'Ronda 2: Toca la palabra que rima con SOL';
    return 'Ronda 3: Toca las DOS palabras que riman entre sí';
  }

  List<String> get opciones {
    if (rondaActual == 1) return ['TAZA', 'MANZANA', 'PERRO', 'LIBRO'];
    if (rondaActual == 2) return ['CARACOL', 'ZAPATO', 'GATO', 'MESA'];
    return ['GATO', 'PATO', 'LUNA', 'PEZ'];
  }

  void _verificarJugada(String palabra) {
    if (!widget.actividad.jugando) return;

    // --- LÓGICA RONDA 1 ---
    if (rondaActual == 1) {
      if (palabra == 'TAZA') {
        widget.actividad.acierto(
          mensaje: '¡Muy bien! CASA y TAZA riman.',
          audio: 'assets/audio/aciertos/equipo_2_acierto_r1.mp3',
        );
        setState(() {
          rondaActual = 2;
          mostrarPista = false; // Oculta la pista anterior al pasar a Ronda 2
        });
        Future.delayed(const Duration(milliseconds: 6000), () {
          if (mounted && widget.actividad.jugando && rondaActual == 2) {
            widget.piezas.audio.reproducirLinea(
              'assets/audio/indicaciones/equipo_2_intro_r2.mp3',
            );
          }
        });
      } else {
        widget.actividad.error(
          mensaje: '¡Casi! Escucha otra vez e inténtalo de nuevo.',
          audio: 'assets/audio/reintentos/equipo_2_error.mp3',
        );
      }
      return;
    }

    // --- LÓGICA RONDA 2 ---
    if (rondaActual == 2) {
      if (palabra == 'CARACOL') {
        widget.actividad.acierto(
          mensaje: '¡Eso es! SOL y CARACOL riman.',
          audio: 'assets/audio/aciertos/equipo_2_acierto_r2.mp3',
        );
        setState(() {
          rondaActual = 3;
          mostrarPista = false; // Oculta la pista anterior al pasar a Ronda 3
        });
        Future.delayed(const Duration(milliseconds: 6000), () {
          if (mounted && widget.actividad.jugando && rondaActual == 3) {
            widget.piezas.audio.reproducirLinea(
              'assets/audio/indicaciones/equipo_2_intro_r3.mp3',
            );
          }
        });
      } else {
        widget.actividad.error(
          mensaje: '¡Casi! Escucha otra vez e inténtalo de nuevo.',
          audio: 'assets/audio/reintentos/equipo_2_error.mp3',
        );
      }
      return;
    }

    // --- LÓGICA RONDA 3 (Emparejar GATO y PATO) ---
    if (rondaActual == 3) {
      setState(() {
        if (seleccionadasRonda3.contains(palabra)) {
          seleccionadasRonda3.remove(
            palabra,
          ); // Deseleccionar si vuelve a tocar
        } else {
          seleccionadasRonda3.add(palabra);
        }
      });

      // Cuando ya tocó 2 tarjetas, revisamos si son GATO y PATO
      if (seleccionadasRonda3.length == 2) {
        final esParCorrecto =
            seleccionadasRonda3.contains('GATO') &&
            seleccionadasRonda3.contains('PATO');

        if (esParCorrecto) {
          widget.actividad.ganar(
            mensaje: '¡Increíble! ¡Has superado todas las rondas!',
            audio: 'assets/audio/victorias/equipo_2_victoria.mp3',
          );
        } else {
          widget.actividad.error(
            mensaje: '¡Casi! Esas dos palabras no riman. Inténtalo otra vez.',
            audio: 'assets/audio/reintentos/equipo_2_error.mp3',
          );
          // Limpia la selección después de un instante para reintentar
          Future.delayed(const Duration(milliseconds: 600), () {
            if (mounted) {
              setState(() => seleccionadasRonda3.clear());
            }
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background/equipo_2_fondo.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Encabezado con instrucción de la ronda y dinosaurio guía
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(110),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          instruccionRonda,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 6),
                        widget.piezas.consigna(
                          estilo: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                widget.piezas.sprite(ancho: 80, alto: 100),
              ],
            ),

            const SizedBox(height: 8),

            // Botones de apoyo del Taller (Audio y Pista)
            Wrap(
              spacing: 12,
              children: [
                GestureDetector(
                  onTap: () {
                    if (rondaActual == 1) {
                      widget.piezas.audio.reproducirLinea(
                        'assets/audio/indicaciones/equipo_2_intro_r1.mp3',
                      );
                    } else if (rondaActual == 2) {
                      widget.piezas.audio.reproducirLinea(
                        'assets/audio/indicaciones/equipo_2_intro_r2.mp3',
                      );
                    } else {
                      widget.piezas.audio.reproducirLinea(
                        'assets/audio/indicaciones/equipo_2_intro_r3.mp3',
                      );
                    }
                  },
                  child: AbsorbPointer(
                    child: widget.piezas.botonAudio(tamano: 44),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    widget.actividad.pista(
                      texto: pistaRonda,
                      audio: audioPistaRonda,
                    );
                    setState(() => mostrarPista = true);
                  },
                  child: AbsorbPointer(
                    child: widget.piezas.botonPista(tamano: 44),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Tarjeta Modelo Superior con forma de huevo (Solo visible en Rondas 1 y 2)
            if (palabraModelo.isNotEmpty) ...[
              SizedBox(
                width: 130,
                height: 145,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/images/ui/huevo_cafe.png',
                      fit: BoxFit.contain,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        palabraModelo,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Cuadrícula de 4 tarjetas grandes para tocar
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: opciones.map((palabra) {
                final estaSeleccionada = seleccionadasRonda3.contains(palabra);
                return SizedBox(
                  width: 160,
                  height: 75,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: estaSeleccionada
                          ? const Color(
                              0xFF81C784,
                            ) // Verde suave al seleccionar
                          : const Color(0xFFE07A5F), // Tono cálido de su paleta
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => _verificarJugada(palabra),
                    child: Text(
                      palabra,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),

            // Mensajes dinámicos del Taller con fondo oscuro para mejor lectura
            if ((widget.actividad.jugando && mostrarPista) ||
                widget.piezas.mensaje != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withAlpha(110),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    widget.piezas.pista(
                      animar: true,
                      visible: widget.actividad.jugando && mostrarPista,
                      estilo: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.amberAccent,
                      ),
                    ),
                    widget.piezas.respuesta(
                      animar: true,
                      estilo: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

            if (widget.actividad.ronda.completada)
              widget.piezas.botonContinuar(),
          ],
        ),
      ),
    );
  }
}
