import 'package:flutter/material.dart';

import '../theme/tema_jurasico.dart';

/// Una opción con texto editable sobre un huevo del kit.
class OpcionHuevo extends StatelessWidget {
  const OpcionHuevo({
    super.key,
    required this.arte,
    required this.archivo,
    required this.texto,
    required this.onPressed,
  });

  final TemaJurasico arte;
  final String archivo;
  final String texto;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onPressed == null ? 0.72 : 1,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide.none,
          padding: EdgeInsets.zero,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: onPressed,
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            alignment: Alignment.center,
            fit: StackFit.expand,
            children: [
              arte.imagen('ui/$archivo'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      texto,
                      style: TextStyle(
                        color: TemaJurasico.tinta,
                        fontFamily: arte.fuente,
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
