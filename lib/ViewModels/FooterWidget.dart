// ─── FOOTER ───────────────────────────────────────────────────────────────────
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Models/PortfolioData.dart';
import '../Utils/AppColors.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 56, vertical: 28),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      // Wrap so the two labels stack instead of overflowing on narrow screens.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 24,
        runSpacing: 8,
        children: [
          Text(
            '© ${DateTime.now().year} ${PortfolioData.name}',
            style: GoogleFonts.spaceGrotesk(
              fontSize: 11,
              color: AppColors.gray,
              letterSpacing: 1,
            ),
          ),
          Text(
            'BUILT WITH FLUTTER',
            style: GoogleFonts.spaceGrotesk(
              fontSize: 11,
              color: AppColors.gray,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }
}
