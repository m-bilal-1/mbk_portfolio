
// ─── APP ROOT ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Utils/AppColors.dart';
import 'PortfolioHome.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Brightness>(
      valueListenable: AppColors.brightness,
      builder: (context, brightness, _) {
        final scheme = ColorScheme.fromSeed(
          seedColor: AppColors.accentGlow,
          brightness: brightness,
        ).copyWith(
          primary: AppColors.accentGlow,
          onPrimary: AppColors.onAccentGlow,
          surface: AppColors.bg,
          onSurface: AppColors.text,
          error: AppColors.error,
        );

        return MaterialApp(
          title: 'MBK – Flutter Developer',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: brightness,
            colorScheme: scheme,
            scaffoldBackgroundColor: AppColors.bg,
            splashFactory: NoSplash.splashFactory,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent,
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: AppColors.accentGlow,
              selectionColor: AppColors.accentGlow.withValues(alpha: 0.25),
            ),
            textTheme: GoogleFonts.spaceGroteskTextTheme(
              ThemeData(brightness: brightness).textTheme,
            ).apply(
              bodyColor: AppColors.text,
              displayColor: AppColors.text,
            ),
          ),
          home: const PortfolioHome(),
        );
      },
    );
  }
}
