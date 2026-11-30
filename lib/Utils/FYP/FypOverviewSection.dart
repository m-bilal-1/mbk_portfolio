import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

 import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

class FypOverviewSection extends StatelessWidget {
  const FypOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cols = FypBreakpoints.isMobile(w)
            ? 1
            : FypBreakpoints.isTablet(w)
                ? 2
                : 2;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'Project Overview'),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                childAspectRatio: cols == 1 ? 2.3 : 2.6,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: FypDetailsData.overview.length,
              itemBuilder: (_, i) {
                final item = FypDetailsData.overview[i];
                return FypFadeInUp(
                  delay: Duration(milliseconds: 80 * i),
                  child: FypGlowCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['label']!.toUpperCase(),
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 11,
                            color: AppColors.accentGlow,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item['text']!,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 12.5,
                            color: AppColors.gray,
                            height: 1.7,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
