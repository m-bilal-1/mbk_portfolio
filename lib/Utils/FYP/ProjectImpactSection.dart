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
                childAspectRatio: cols == 1 ? 3.4 : 1.3,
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
                        Text(item['icon']!, style: const TextStyle(fontSize: 28)),
                        const SizedBox(height: 10),
                        Text(
                          item['label']!,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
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
