import 'package:flutter/material.dart';

import '../../core/brand/hutatsu_mark.dart';

/// The finished Hutatsu mark (white crescent and blade, red slash) — the same
/// artwork as the Home app-bar logo — drawn from the vector shapes so it stays
/// sharp at any size. Drawn once; the loader only scales it.
class LoadingMarkPaint extends StatelessWidget {
  const LoadingMarkPaint({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: const CustomPaint(painter: _MarkPainter()),
  );
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  static const Color _red = Color(0xFFF80C19);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / HutatsuMark.side);
    final white = Paint()..color = Colors.white;
    canvas.drawPath(HutatsuMark.crescent, white);
    canvas.drawPath(HutatsuMark.blade, white);
    canvas.drawPath(HutatsuMark.slash, Paint()..color = _red);
  }

  @override
  bool shouldRepaint(_MarkPainter old) => false;
}
