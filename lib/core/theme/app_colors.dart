import 'package:flutter/material.dart';

/// Sakura Glass palette (owner-picked mock C, 27 Dec 2026 — see design.md).
/// Visual tokens only: structure, layout and logic are unchanged from the
/// existing UI. Runtime-mutable surfaces keep their shape so AMOLED,
/// Material You and the custom-background picker keep working as before.
abstract class AppColors {
  // ── Sakura Glass tokens ─────────────────────────────────────────────────
  static const Color sakuraLavender = Color(0xFFE9E4F7);
  static const Color sakuraPinkMist = Color(0xFFF7DCE8);
  static const Color sakuraBlush = Color(0xFFFBEFF3);
  static const Color sakura = Color(0xFFE84A6F);
  static const Color sakuraDeep = Color(0xFFC73A5B);
  static const Color sakuraSoft = Color(0xFFF0627A);
  static const Color violet = Color(0xFF8B7FD4);
  static const Color glassFill = Color(0xB8FFFFFF);
  static const Color glassBorder = Color(0xA6FFFFFF);

  /// Background gradient: light violet into sakura pink.
  static const sakuraGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [sakuraLavender, sakuraPinkMist, sakuraBlush],
  );

  /// CTA gradient.
  static const sakuraCtaGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [sakuraSoft, sakura],
  );

  /// The default Sakura Glass background (gradient midpoint).
  static const Color defaultBg = Color(0xFFF3EAF6);

  static const Color defaultSurface = Color(0xFFFFFFFF);
  static const Color defaultSurface2 = Color(0xFFF1E6F4);

  /// Background + card surfaces. Runtime-mutable for the AMOLED (pure-black)
  /// toggle: set by [ThemeController] at startup.
  static Color bg = defaultBg;
  static Color surface = defaultSurface;
  static Color surface2 = defaultSurface2;

  /// Settings card fill — a glass step between [bg] and [surface].
  static Color get settingsCard => Color.lerp(bg, surface, 0.5)!;
  static const textPrimary = Color(0xFF2B2A5E);
  static const textSecondary = Color(0xFF5B5570);
  static const textTertiary = Color(0xFF8A8199);
  static const hairline = Color(0x1A2B2A5E);

  /// Brand palette: vermilion torii gate, cream ground, indigo ink.
  static const Color cream = Color(0xFFFFF7F9);
  static const Color vermilion = Color(0xFFE34234);
  static const Color vermilionDeep = Color(0xFFB92C1E);
  static const Color gold = Color(0xFFD9A441);
  static const Color ink = Color(0xFF2B2A5E);

  /// Sakura pink — the default accent.
  static const Color defaultAccent = sakura;

  /// The app-wide accent. Runtime-mutable so it can be themed: set once at
  /// startup by [ThemeController] and updated when the user picks a new colour.
  static Color accent = defaultAccent;

  /// A ~15% tint of [accent] for chips/highlights.
  static Color get accentSoft => accent.withValues(alpha: 0.15);

  /// Bottom-up scrim for art overlays (deep indigo -> transparent), so text
  /// over posters and hero art stays readable on the light theme.
  static const scrim = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [Color(0xF22B2A5E), Color(0x002B2A5E)],
    stops: [0.0, 0.65],
  );
}
