import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Shared vertical alignment edges and spacing tokens so headers, metric strips,
/// panels, tables, and drawers align cleanly across every viewport.
final class AppLayout {
  const AppLayout._();

  static const double maxContentWidth = 1360;
  static const double pageGutterDesktop = 24;
  static const double pageGutterMobile = 16;
  static const double panelPadX = 16;
  static const double panelHeaderHeight = 40;
  static const double sectionGap = 16;
  static const double topBarHeight = 52;
  static const double sidebarWidth = 224;
  static const double desktopBreakpoint = 840;

  static double gutterFor(bool isDesktop) =>
      isDesktop ? pageGutterDesktop : pageGutterMobile;
}

/// Cohesive neutral Zinc-family dark palette — one gray temperature across all
/// surfaces, hairlines, and text. Semantic accents are reserved strictly for status.
final class AppPalette {
  const AppPalette._();

  // Single neutral gray family (Zinc temperature: subtle cool-neutral, uniform hue).
  static const Color canvas = Color(0xFF0A0A0B);
  static const Color terminal = Color(0xFF070708);
  static const Color sidebar = Color(0xFF0E0E10);
  static const Color surface = Color(0xFF111113);
  static const Color surfaceElevated = Color(0xFF18181B);
  static const Color border = Color(0xFF222225);
  static const Color borderStrong = Color(0xFF323236);

  // Typography hierarchy (WCAG AA verified on #0A0A0B and #111113 surfaces).
  static const Color textPrimary = Color(0xFFFAFAFA); // ~18:1 on #111113
  static const Color textSecondary = Color(0xFFA1A1AA); // ~7.4:1 on #111113
  static const Color textMuted = Color(0xFF8C8C96); // ~5.6:1 on #111113
  static const Color iconMuted = Color(0xFF71717A); // Non-text icons/dividers

  // Semantic accents only — no decorative glow borders or extra hues.
  static const Color emerald = Color(0xFF00E599);
  static const Color amber = Color(0xFFF59E0B);
  static const Color red = Color(0xFFEF4444);
  static const Color cyan = Color(0xFF38BDF8);

  // Aliases kept consistent with existing call sites.
  static const Color accent = cyan;
  static const Color rose = red;
  static const Color indigo = cyan;
  static const Color violet = amber;
  static const Color teal = emerald;
}

final class AppTheme {
  const AppTheme._();

  static const double radiusSharp = 4;
  static const double radiusPanel = 6;
  static const Duration fastDuration = Duration(milliseconds: 160);
  static const Curve fastCurve = Curves.easeOutCubic;

  /// Monospace style with slashed zeros and tabular figures enabled globally.
  static TextStyle mono({
    double fontSize = 12,
    Color color = AppPalette.textSecondary,
    FontWeight fontWeight = FontWeight.w500,
    double? height,
    double letterSpacing = 0.0,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
      fontFeatures: const [
        FontFeature.slashedZero(),
        FontFeature.tabularFigures(),
      ],
    );
  }

  /// Uppercase UI label style kept at readable weight (w600) and contrast.
  static TextStyle labelCaps({
    double fontSize = 10.5,
    Color color = AppPalette.textMuted,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      letterSpacing: 0.85,
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme.dark(
      primary: AppPalette.textPrimary,
      onPrimary: AppPalette.canvas,
      secondary: AppPalette.cyan,
      onSecondary: AppPalette.canvas,
      error: AppPalette.red,
      onError: AppPalette.canvas,
      surface: AppPalette.surface,
      onSurface: AppPalette.textPrimary,
      surfaceContainerHighest: AppPalette.surfaceElevated,
      outline: AppPalette.border,
      outlineVariant: AppPalette.borderStrong,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppPalette.canvas,
      canvasColor: AppPalette.sidebar,
      dividerColor: AppPalette.border,
      focusColor: AppPalette.cyan.withValues(alpha: 0.14),
      hoverColor: AppPalette.surfaceElevated,
      splashColor: AppPalette.borderStrong.withValues(alpha: 0.3),
      highlightColor: Colors.transparent,
      dividerTheme: const DividerThemeData(
        color: AppPalette.border,
        thickness: 1,
        space: 1,
      ),
    );

    final interText = GoogleFonts.interTextTheme(base.textTheme).apply(
      bodyColor: AppPalette.textPrimary,
      displayColor: AppPalette.textPrimary,
    );

    final focusRingSide = WidgetStateProperty.resolveWith<BorderSide?>((states) {
      if (states.contains(WidgetState.focused)) {
        return const BorderSide(color: AppPalette.cyan, width: 1.5);
      }
      return null;
    });

    final outlinedSide = WidgetStateProperty.resolveWith<BorderSide>((states) {
      if (states.contains(WidgetState.focused)) {
        return const BorderSide(color: AppPalette.cyan, width: 1.5);
      }
      if (states.contains(WidgetState.hovered)) {
        return const BorderSide(color: AppPalette.borderStrong, width: 1);
      }
      return const BorderSide(color: AppPalette.border, width: 1);
    });

    return base.copyWith(
      textTheme: interText,
      cardTheme: CardThemeData(
        color: AppPalette.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusPanel),
          side: const BorderSide(color: AppPalette.border),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppPalette.surface,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 15.5,
          fontWeight: FontWeight.w600,
          color: AppPalette.textPrimary,
          letterSpacing: -0.2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusPanel),
          side: const BorderSide(color: AppPalette.borderStrong),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.canvas,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        hintStyle: GoogleFonts.inter(
          color: AppPalette.textMuted,
          fontSize: 12.5,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: GoogleFonts.inter(
          color: AppPalette.textSecondary,
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
        ),
        errorStyle: mono(
          fontSize: 11,
          color: AppPalette.red,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSharp),
          borderSide: const BorderSide(color: AppPalette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSharp),
          borderSide: const BorderSide(color: AppPalette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSharp),
          borderSide: const BorderSide(color: AppPalette.cyan, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSharp),
          borderSide: const BorderSide(color: AppPalette.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSharp),
          borderSide: const BorderSide(color: AppPalette.red, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppPalette.surfaceElevated;
            }
            if (states.contains(WidgetState.hovered)) {
              return const Color(0xFFE4E4E7);
            }
            return AppPalette.textPrimary;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppPalette.textMuted;
            }
            return AppPalette.canvas;
          }),
          side: focusRingSide,
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          ),
          minimumSize: const WidgetStatePropertyAll(Size(0, 34)),
          textStyle: WidgetStatePropertyAll(
            GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 12.5,
              letterSpacing: -0.1,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radiusSharp),
            ),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.focused)) {
              return AppPalette.surfaceElevated;
            }
            return AppPalette.surface;
          }),
          foregroundColor: const WidgetStatePropertyAll(AppPalette.textPrimary),
          side: outlinedSide,
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          ),
          minimumSize: const WidgetStatePropertyAll(Size(0, 34)),
          textStyle: WidgetStatePropertyAll(
            GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              fontSize: 12.5,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radiusSharp),
            ),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.focused)) {
              return AppPalette.textPrimary;
            }
            return AppPalette.textSecondary;
          }),
          overlayColor: WidgetStatePropertyAll(
            AppPalette.surfaceElevated.withValues(alpha: 0.7),
          ),
          side: focusRingSide,
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          ),
          minimumSize: const WidgetStatePropertyAll(Size(0, 30)),
          textStyle: WidgetStatePropertyAll(
            GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radiusSharp),
            ),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.focused) ||
                states.contains(WidgetState.hovered)) {
              return AppPalette.textPrimary;
            }
            return AppPalette.textSecondary;
          }),
          overlayColor: WidgetStatePropertyAll(AppPalette.surfaceElevated),
          side: focusRingSide,
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radiusSharp),
            ),
          ),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: AppPalette.canvas,
        selectedColor: AppPalette.surfaceElevated,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        labelStyle: mono(fontSize: 11, color: AppPalette.textSecondary),
        secondaryLabelStyle: mono(
          fontSize: 11,
          color: AppPalette.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        side: const BorderSide(color: AppPalette.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSharp),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppPalette.surfaceElevated,
          borderRadius: BorderRadius.circular(radiusSharp),
          border: Border.all(color: AppPalette.borderStrong),
        ),
        textStyle: mono(fontSize: 11, color: AppPalette.textPrimary),
        waitDuration: const Duration(milliseconds: 220),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppPalette.surfaceElevated,
        elevation: 0,
        contentTextStyle: mono(fontSize: 12, color: AppPalette.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSharp),
          side: const BorderSide(color: AppPalette.borderStrong),
        ),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(AppPalette.borderStrong),
        thickness: WidgetStateProperty.all(6),
        radius: const Radius.circular(2),
      ),
    );
  }
}

/// Ensures button labels never wrap to two lines across viewports.
class OneLineText extends StatelessWidget {
  const OneLineText(
    this.text, {
    this.style,
    super.key,
  });

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
  }
}
