
// ─── SECTION WRAPPER ─────────────────────────────────────────────────────────
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Utils/AppColors.dart';

/// Shared layout for every home-page section: consistent padding, a numbered
/// heading, and content centred at [kContentMaxWidth] on wide screens.
class SectionWrapper extends StatelessWidget {
  final String sectionNum;
  final String title;
  final Widget child;

  const SectionWrapper({
    super.key,
    required this.sectionNum,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 700;
    final hPad = isMobile ? 24.0 : 56.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: isMobile ? 72 : 104),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kContentMaxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section header
              Text(
                sectionNum,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 12,
                  color: AppColors.accentGlow,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title.toUpperCase(),
                style: GoogleFonts.bebasNeue(
                  fontSize: isMobile ? 40 : 56,
                  color: AppColors.text,
                  letterSpacing: 2,
                  height: 1,
                ),
              ),
              Container(
                width: 40,
                height: 3,
                margin: const EdgeInsets.only(top: 16, bottom: 44),
                decoration: BoxDecoration(
                  color: AppColors.accentGlow,
                  borderRadius: AppRadius.pillR,
                ),
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
