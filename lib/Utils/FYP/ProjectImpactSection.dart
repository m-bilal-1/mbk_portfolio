import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

class ProjectImpactSection extends StatelessWidget {
  const ProjectImpactSection({super.key});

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

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'Project Impact'),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                mainAxisExtent: 128,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: FypDetailsData.impact.length,
              itemBuilder: (_, i) {
                final item = FypDetailsData.impact[i];
                return FypFadeInUp(
                  delay: Duration(milliseconds: 70 * i),
                  child: FypGlowCard(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.accentGlow.withValues(alpha: 0.1),
                            borderRadius: AppRadius.controlR,
                          ),
                          child: Icon(item.icon, size: 22, color: AppColors.accentGlow),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.title,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                            height: 1.4,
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
