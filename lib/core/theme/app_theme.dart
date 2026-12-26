import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import '../ui/performance_prefs.dart';
import 'app_colors.dart';
import 'app_text.dart';

/// Performance mode: screens just appear, no slide/zoom transition.
class _InstantTransitions extends PageTransitionsBuilder {
  const _InstantTransitions();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}

/// Hutatsu Sakura Glass theme (design.md): lavender-to-sakura gradient
/// ground, glass surfaces, indigo text, sakura/vermilion accents.
/// One central theme drives every Material surface (cards, chips, buttons,
/// inputs, navigation, dialogs, sheets) so the whole UI changes together
/// without touching feature logic.
ThemeData buildAppTheme() {
  final accent = AppColors.accent;
  final scheme = ColorScheme.light(
    surface: AppColors.bg,
    surfaceContainerLowest: AppColors.ink,
    surfaceContainerLow: AppColors.surface,
    surfaceContainer: AppColors.surface,
    surfaceContainerHigh: AppColors.surface2,
    surfaceContainerHighest: AppColors.surface2,
    primary: accent,
    onPrimary: AppColors.cream,
    primaryContainer: AppColors.sakuraDeep,
    onPrimaryContainer: AppColors.cream,
    secondary: AppColors.violet,
    onSecondary: AppColors.cream,
    secondaryContainer: AppColors.surface2,
    onSecondaryContainer: AppColors.cream,
    tertiary: AppColors.vermilion,
    onTertiary: AppColors.cream,
    error: const Color(0xFFFF6B5E),
    onError: AppColors.cream,
    onSurface: AppColors.textPrimary,
    onSurfaceVariant: AppColors.textSecondary,
    outline: AppColors.hairline,
    outlineVariant: AppColors.hairline,
  );
  final radius = BorderRadius.circular(20);
  return ThemeData(
    useMaterial3: true,
    fontFamily: AppText.fontFamily,
    fontFamilyFallback: AppText.fontFamilyFallback,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.bg,
    canvasColor: AppColors.bg,
    dividerColor: AppColors.hairline,
    splashFactory: PerformancePrefs.enabled
        ? NoSplash.splashFactory
        : InkSparkle.splashFactory,
    pageTransitionsTheme: PerformancePrefs.enabled
        ? const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: _InstantTransitions(),
              TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
              TargetPlatform.fuchsia: _InstantTransitions(),
            },
          )
        : null,
    textTheme: TextTheme(
      displayLarge: AppText.largeTitle,
      headlineMedium: AppText.title,
      titleLarge: AppText.title,
      titleMedium: AppText.headline,
      bodyLarge: AppText.body.copyWith(fontSize: 16),
      bodyMedium: AppText.body,
      bodySmall: AppText.caption,
      labelLarge: AppText.button,
      labelMedium: AppText.overline,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: AppText.barTitle,
    ),
    cardTheme: CardThemeData(
      color: AppColors.glassFill,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.hairline),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surface2,
      selectedColor: accent,
      disabledColor: AppColors.surface,
      labelStyle: AppText.caption.copyWith(color: AppColors.textPrimary),
      secondaryLabelStyle: AppText.caption.copyWith(color: AppColors.cream),
      side: const BorderSide(color: AppColors.hairline),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: AppColors.cream,
        textStyle: AppText.button,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.surface2,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        textStyle: AppText.button,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.sakuraDeep,
        side: BorderSide(color: accent.withValues(alpha: 0.7)),
        textStyle: AppText.button,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: accent,
        textStyle: AppText.button,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        backgroundColor: AppColors.surface2.withValues(alpha: 0.6),
        shape: const CircleBorder(),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.glassFill,
      hintStyle: AppText.body.copyWith(color: AppColors.textTertiary),
      labelStyle: AppText.caption,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.hairline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: const BorderSide(color: AppColors.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: accent, width: 1.6),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.glassFill,
      surfaceTintColor: Colors.transparent,
      indicatorColor: accent.withValues(alpha: 0.22),
      elevation: 0,
      height: 68,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => AppText.caption.copyWith(
          color: states.contains(WidgetState.selected)
              ? AppColors.sakuraDeep
              : AppColors.textTertiary,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? accent
              : AppColors.textSecondary,
          size: 24,
        ),
      ),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: AppColors.surface,
      indicatorColor: accent.withValues(alpha: 0.22),
      selectedIconTheme: IconThemeData(color: accent),
      unselectedIconTheme: const IconThemeData(color: AppColors.textSecondary),
      selectedLabelTextStyle: AppText.caption.copyWith(color: AppColors.sakuraDeep),
      unselectedLabelTextStyle: AppText.caption,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColors.sakuraDeep,
      unselectedLabelColor: AppColors.textTertiary,
      indicatorColor: accent,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.transparent,
      labelStyle: AppText.headline.copyWith(fontSize: 15),
      unselectedLabelStyle: AppText.headline.copyWith(fontSize: 15),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: AppColors.textSecondary,
      textColor: AppColors.textPrimary,
      titleTextStyle: AppText.headline.copyWith(fontSize: 16),
      subtitleTextStyle: AppText.caption,
      shape: RoundedRectangleBorder(borderRadius: radius),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.glassFill,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      titleTextStyle: AppText.title.copyWith(fontSize: 20),
      contentTextStyle: AppText.body,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.surface2,
      contentTextStyle: AppText.body.copyWith(color: AppColors.textPrimary),
      actionTextColor: accent,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: radius),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: accent,
      inactiveTrackColor: AppColors.surface2,
      thumbColor: AppColors.sakura,
      overlayColor: accent.withValues(alpha: 0.18),
      trackHeight: 4,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.cream
            : AppColors.textTertiary,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? accent : AppColors.surface2,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? accent : Colors.transparent,
      ),
      checkColor: const WidgetStatePropertyAll(AppColors.cream),
      side: const BorderSide(color: AppColors.textTertiary),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? accent
            : AppColors.textTertiary,
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: accent,
      linearTrackColor: AppColors.surface2,
      circularTrackColor: AppColors.surface2,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.hairline,
      thickness: 0.5,
      space: 0.5,
    ),
    iconTheme: const IconThemeData(color: AppColors.textPrimary, size: 24),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(10),
      ),
      textStyle: AppText.caption.copyWith(color: AppColors.textPrimary),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.hairline),
      ),
      textStyle: AppText.body.copyWith(color: AppColors.textPrimary),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textSecondary,
        selectedBackgroundColor: accent,
        selectedForegroundColor: AppColors.cream,
        side: const BorderSide(color: AppColors.hairline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    ),
  );
}
