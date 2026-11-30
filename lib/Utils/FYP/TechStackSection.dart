import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cols = FypBreakpoints.isMobile(w)
            ? 1
            : FypBreakpoints.isTablet(w)
                ? 2
                : 4;

        final categories = FypDetailsData.techStack.entries.toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'Technology Stack'),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                childAspectRatio: cols == 1 ? 1.6 : 1.05,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: categories.length,
              itemBuilder: (_, i) {
                final entry = categories[i];
                return FypFadeInUp(
                  delay: Duration(milliseconds: 70 * i),
                  child: FypGlowCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.key.toUpperCase(),
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 11,
                            color: AppColors.accentGlow,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.value
                              .map((t) => FypChip(label: t, color: AppColors.gray))
                              .toList(),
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
