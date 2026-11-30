// ─── THEME ───────────────────────────────────────────────────────────────────
import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

/// One full set of colors. There is one palette for dark mode and one for
/// light mode; [AppColors] serves whichever is active.
class AppPalette {
  final Color bg; // page background
  final Color surface; // alternating section background
  final Color cardBg; // cards, inputs
  final Color border; // hairlines
  final Color text; // primary text / strong foreground
  final Color gray; // secondary text
  final Color dimGray; // tertiary text, inactive borders
  final Color accent; // emphasised body text (chips, links)
  final Color accentGlow; // brand blue
  final Color onAccentGlow; // text on top of brand blue
  final Color success;
  final Color error;

  const AppPalette({
    required this.bg,
    required this.surface,
    required this.cardBg,
    required this.border,
    required this.text,
    required this.gray,
    required this.dimGray,
    required this.accent,
    required this.accentGlow,
    required this.onAccentGlow,
    required this.success,
    required this.error,
  });
}

const _dark = AppPalette(
  bg: Color(0xFF0A0A0B),
  surface: Color(0xFF111113),
  cardBg: Color(0xFF151518),
  border: Color(0xFF232328),
  text: Color(0xFFF5F5F7),
  gray: Color(0xFF9A9AA3),
  dimGray: Color(0xFF3C3C44),
  accent: Color(0xFFE6E6EA),
  accentGlow: Color(0xFF5AA7FF),
  onAccentGlow: Color(0xFF07121F),
  success: Color(0xFF3FB950),
  error: Color(0xFFF85149),
);

const _light = AppPalette(
  bg: Color(0xFFFAFAF9),
  surface: Color(0xFFF2F2F0),
  cardBg: Color(0xFFFFFFFF),
  border: Color(0xFFE3E3E0),
  text: Color(0xFF15151A),
  gray: Color(0xFF5F5F68),
  dimGray: Color(0xFFC4C4C8),
  accent: Color(0xFF26262C),
  accentGlow: Color(0xFF1F6FEB),
  onAccentGlow: Color(0xFFFFFFFF),
  success: Color(0xFF1A7F37),
  error: Color(0xFFCF222E),
);

/// Shared corner radii, so every card/button/chip rounds the same way.
class AppRadius {
  static const double card = 14;
  static const double control = 10;
  static const double pill = 999;

  static BorderRadius get cardR => BorderRadius.circular(card);
  static BorderRadius get controlR => BorderRadius.circular(control);
  static BorderRadius get pillR => BorderRadius.circular(pill);
}

/// Maximum width of page content on wide screens.
const double kContentMaxWidth = 1180;

class AppColors {
  AppColors._();

  // Same key the static download page (web/health) uses, so the visitor's
  // choice carries over between the two.
  static const _storageKey = 'theme';

  /// Starts with the visitor's saved choice, else their system preference.
  static final ValueNotifier<Brightness> brightness =
      ValueNotifier(_initialBrightness());

  static Brightness _initialBrightness() {
    final saved = web.window.localStorage.getItem(_storageKey);
    if (saved == 'light') return Brightness.light;
    if (saved == 'dark') return Brightness.dark;
    return WidgetsBinding.instance.platformDispatcher.platformBrightness;
  }

  static bool get isDark => brightness.value == Brightness.dark;
  static AppPalette get _p => isDark ? _dark : _light;

  static Color get bg => _p.bg;
  static Color get surface => _p.surface;
  static Color get cardBg => _p.cardBg;
  static Color get border => _p.border;
  static Color get text => _p.text;
  static Color get gray => _p.gray;
  static Color get dimGray => _p.dimGray;
  static Color get accent => _p.accent;
  static Color get accentGlow => _p.accentGlow;
  static Color get onAccentGlow => _p.onAccentGlow;
  static Color get success => _p.success;
  static Color get error => _p.error;

  /// Darkens bright brand colors (amber, green...) in light mode so text
  /// drawn in them stays readable on a white background.
  static Color readable(Color c) =>
      isDark ? c : Color.lerp(c, const Color(0xFF000000), 0.3)!;

  /// Switches between light and dark and redraws every widget, keeping
  /// scroll positions and other state intact.
  static void toggle() {
    brightness.value = isDark ? Brightness.light : Brightness.dark;
    web.window.localStorage.setItem(_storageKey, isDark ? 'dark' : 'light');
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
  }
}
