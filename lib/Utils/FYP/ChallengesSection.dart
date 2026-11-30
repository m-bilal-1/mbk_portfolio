import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;
import 'package:google_fonts/google_fonts.dart';

 import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

class ChallengesSection extends StatelessWidget {
  const ChallengesSection({super.key});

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
            const FypSectionLabel(label: 'Challenges & Solutions'),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                childAspectRatio: cols == 1 ? 2.4 : 2.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: FypDetailsData.challenges.length,
              itemBuilder: (_, i) {
                final item = FypDetailsData.challenges[i];
                return FypFadeInUp(
                  delay: Duration(milliseconds: 70 * i),
                  child: FypGlowCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(CupertinoIcons.exclamationmark_circle,
                                size: 16, color: AppColors.accentGlow),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                item['title']!,
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Container(
                          height: 1,
                          color: AppColors.border,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(CupertinoIcons.checkmark_seal,
                                size: 14, color: Colors.greenAccent.withOpacity(0.8)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                item['solution']!,
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 12,
                                  color: AppColors.gray,
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ],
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
