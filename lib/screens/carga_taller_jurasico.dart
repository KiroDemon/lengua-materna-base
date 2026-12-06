import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/tema_jurasico.dart';
import '../widget/boton_taller_jurasico.dart';

/// Carga los recursos iniciales antes de abrir el menú.
class CargaTallerJurasico extends StatefulWidget {
  const CargaTallerJurasico({
    super.key,
    required this.menu,
    this.arte = const TemaJurasico(paquete: 'lengua_materna_base'),
    this.imagenes = const [],
    this.precargarAudio,
  });

  final Widget menu;
  final TemaJurasico arte;
  final List<ImageProvider> imagenes;
  final Future<void> Function()? precargarAudio;

  @override
  State<CargaTallerJurasico> createState() => _CargaTallerJurasicoState();
}

class _CargaTallerJurasicoState extends State<CargaTallerJurasico> {
  int _recursosListos = 0;
  int _totalRecursos = 0;
  bool _fallo = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_cargar());
    });
  }

  Future<void> _cargar() async {
    final imagenes = {
      widget.arte.recurso('background/fondo_jurasico.png'),
      widget.arte.recurso('ui/logo_taller_jurasico.png'),
      ...widget.imagenes,
    };
    final cargarAudio = widget.precargarAudio;
    setState(() {
      _fallo = false;
      _recursosListos = 0;
      _totalRecursos = imagenes.length + (cargarAudio == null ? 0 : 1);
    });

    try {
      await Future.wait([
        for (final imagen in imagenes) _registrar(_cargarImagen(imagen)),
        if (cargarAudio != null) _registrar(Future.sync(cargarAudio)),
      ]);
    } catch (_) {
      if (mounted) setState(() => _fallo = true);
      return;
    }
    if (!mounted) return;
    unawaited(
      Navigator.of(context).pushReplacement<void, void>(
        MaterialPageRoute(builder: (_) => widget.menu),
      ),
    );
  }

  Future<void> _registrar(Future<void> recurso) async {
    await recurso;
    if (mounted) setState(() => _recursosListos++);
  }

  Future<void> _cargarImagen(ImageProvider imagen) async {
    Object? fallo;
    await precacheImage(imagen, context, onError: (error, _) => fallo = error);
    if (fallo != null) throw fallo!;
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      backgroundColor: TemaJurasico.crema,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LogoTallerJurasico(arte: widget.arte),
                  const SizedBox(height: 24),
                  if (_fallo) ...[
                    const Text(
                      'Ocurrió un error al cargar los recursos.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _cargar,
                      child: const Text('Reintentar'),
                    ),
                  ] else ...[
                    LinearProgressIndicator(
                      value: _totalRecursos == 0
                          ? null
                          : _recursosListos / _totalRecursos,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Cargando recursos…',
                      textAlign: TextAlign.center,
                      style: tema.textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
