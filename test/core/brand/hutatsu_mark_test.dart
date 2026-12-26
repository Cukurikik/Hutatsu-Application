import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hutatsu/core/brand/hutatsu_mark.dart';

void main() {
  group('parseMarkPath', () {
    test('builds a closed shape from M/L/Z', () {
      final p = HutatsuMark.parseMarkPath('M0,0 L10,0 L10,10 L0,10 Z');
      expect(p.getBounds(), const Rect.fromLTRB(0, 0, 10, 10));
      expect(p.contains(const Offset(5, 5)), isTrue);
    });

    test('handles several subpaths, which is how the mark is stored', () {
      final p = HutatsuMark.parseMarkPath(
        'M0,0 L4,0 L4,4 Z M10,10 L14,10 L14,14 Z',
      );
      expect(p.getBounds(), const Rect.fromLTRB(0, 0, 14, 14));
    });

    test(
      'throws on a command it cannot draw, rather than drawing it wrong',
      () {
        // Silently skipping a curve would render a subtly wrong logo, which is
        // far harder to notice than a crash at parse time.
        expect(
          () => HutatsuMark.parseMarkPath('M0,0 C1,1 2,2 3,3 Z'),
          throwsFormatException,
        );
      },
    );
  });

  group('the mark itself', () {
    test('all three parts parse and are non-empty', () {
      for (final p in [
        HutatsuMark.crescent,
        HutatsuMark.blade,
        HutatsuMark.slash,
      ]) {
        expect(p.getBounds().isEmpty, isFalse);
      }
    });

    test('every part sits inside the box the painter scales from', () {
      const box = Rect.fromLTRB(0, 0, 512, 512);
      for (final entry in {
        'crescent': HutatsuMark.crescent,
        'blade': HutatsuMark.blade,
        'slash': HutatsuMark.slash,
      }.entries) {
        final b = entry.value.getBounds();
        expect(
          box.contains(b.topLeft) && box.contains(b.bottomRight),
          isTrue,
          reason: '${entry.key} escapes the 512 box at $b',
        );
      }
    });

    test('torii parts have their shapes', () {
      final frame = HutatsuMark.frame.getBounds();
      final play = HutatsuMark.play.getBounds();
      final beam = HutatsuMark.beam.getBounds();
      expect(frame.width, greaterThan(200));
      expect(play.width, lessThan(frame.width));
      expect(beam.width, greaterThan(frame.width));
      expect(identical(HutatsuMark.crescent, HutatsuMark.frame), isTrue);
    });

    test('paths are cached, not reparsed on every frame', () {
      expect(identical(HutatsuMark.crescent, HutatsuMark.crescent), isTrue);
      expect(identical(HutatsuMark.slash, HutatsuMark.slash), isTrue);
    });
  });
}
