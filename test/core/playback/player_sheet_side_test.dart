import 'package:flutter_test/flutter_test.dart';
import 'package:hutatsu/core/playback/playback_prefs.dart';

void main() {
  test(
    'only left and right move the player menus; anything else is the bottom',
    () {
      expect(PlaybackPrefs.normalizePlayerSheetSide('left'), 'left');
      expect(PlaybackPrefs.normalizePlayerSheetSide('right'), 'right');
      expect(PlaybackPrefs.normalizePlayerSheetSide('bottom'), 'bottom');
      expect(PlaybackPrefs.normalizePlayerSheetSide('top'), 'bottom');
      expect(PlaybackPrefs.normalizePlayerSheetSide(null), 'bottom');
    },
  );
}
