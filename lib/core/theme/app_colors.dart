import 'package:flutter/material.dart';

abstract class AppColors {
  /// The default near-black background.
  static const Color defaultBg = Color(0xFF141013);

  static const Color defaultSurface = Color(0xFF20181B);
  static const Color defaultSurface2 = Color(0xFF2B2024);

  /// Background + card surfaces. Runtime-mutable for the AMOLED (pure-black)
  /// toggle: set by [ThemeController] at startup. Default to the original
  /// values, so an untouched install looks exactly as before. AMOLED darkens
  /// all three so the whole app reads near-black on OLED.
  static Color bg = defaultBg;
  static Color surface = defaultSurface;
  static Color surface2 = defaultSurface2;

  /// Settings card fill — a dark step just above [bg] (darker than [surface]),
  /// so the card reads as a subtle dark container. Tune the 0.35 toward 0 for
  /// even darker (closer to the background) or toward 1 for lighter.
  static Color get settingsCard => Color.lerp(bg, surface, 0.5)!;
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFC9BBAE);
  static const textTertiary = Color(0xFF9A8A7E);
  static const hairline = Color(0x14FFFFFF);

  /// Torii palette (owner-picked mark): vermilion gate, cream ground, warm ink.
  static const Color cream = Color(0xFFF7EFE0);
  static const Color vermilion = Color(0xFFE34234);
  static const Color vermilionDeep = Color(0xFFB92C1E);
  static const Color gold = Color(0xFFD9A441);
  static const Color ink = Color(0xFF141013);

  /// Vermilion torii signature — the default accent.
  static const Color defaultAccent = Color(0xFFE34234);

  /// The app-wide accent. Runtime-mutable so it can be themed: set once at
  /// startup by [ThemeController] and updated when the user picks a new colour.
  /// Defaults to [defaultAccent], so an untouched install looks exactly as
  /// before. NOT `const` — the 24 former const call-sites were de-const'd.
  static Color accent = defaultAccent;

  /// A ~15% tint of [accent] for chips/highlights. Derived so it always tracks
  /// the chosen accent (was the const `0x26E34234`).
  static Color get accentSoft => accent.withValues(alpha: 0.15);

  /// Bottom-up scrim for art overlays (near-black -> transparent).
  static const scrim = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [Color(0xF2141013), Color(0x00141013)],
    stops: [0.0, 0.65],
  );
}
