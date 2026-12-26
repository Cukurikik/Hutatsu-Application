import 'dart:ui';

/// The official Hutatsu torii mark as drawable geometry, split into the
/// three parts the splash animates independently: the gate frame (two
/// pillars + crossbar forming an H), the white play triangle, and the
/// curved top beam. Coordinates live in a {0, 0, 512, 512} box.
///
/// Legacy getters ([crescent], [blade], [slash]) remain as aliases so
/// existing painters/tests keep compiling; the artwork is torii now.
class HutatsuMark {
  HutatsuMark._();

  static const double side = 512;

  /// Kept for splash animation math; the torii itself is upright.
  static const double bladeAngleDeg = 0;

  static const String _frame =
      'M128,168 L176,168 L176,440 L128,440 Z '
      'M336,168 L384,168 L384,440 L336,440 Z '
      'M152,224 L360,224 L360,260 L152,260 Z ';
  static const String _play = 'M228,292 L228,376 L304,334 Z ';
  static const String _beam =
      'M72,128 L140,142 L220,150 L292,150 L372,142 L440,128 '
      'L440,176 L372,188 L292,194 L220,194 L140,188 L72,176 Z ';

  static Path? _f, _p, _b;

  static Path get frame => _f ??= parseMarkPath(_frame);
  static Path get play => _p ??= parseMarkPath(_play);
  static Path get beam => _b ??= parseMarkPath(_beam);

  /// Legacy aliases (artwork is torii; names kept for compatibility).
  static Path get crescent => frame;
  static Path get blade => play;
  static Path get slash => beam;

  /// Minimal parser for M/L/Z path data.
  static Path parseMarkPath(String d) {
    final path = Path()..fillType = PathFillType.evenOdd;
    for (final token in d.split(' ')) {
      if (token.isEmpty) continue;
      final cmd = token[0];
      if (cmd == 'Z') {
        path.close();
        continue;
      }
      final xy = token.substring(1).split(',');
      final x = double.parse(xy[0]);
      final y = double.parse(xy[1]);
      if (cmd == 'M') {
        path.moveTo(x, y);
      } else if (cmd == 'L') {
        path.lineTo(x, y);
      } else {
        throw FormatException('unsupported path command', d);
      }
    }
    return path;
  }
}
