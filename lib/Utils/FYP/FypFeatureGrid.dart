import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

 import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

class FypFeatureGrid extends StatelessWidget {
  const FypFeatureGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cols = FypBreakpoints.isMobile(w)
            ? 1
            : FypBreakpoints.isTablet(w)
                ? 2
                : 3;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'Key Features'),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                childAspectRatio: cols == 1 ? 3.5 : 2.2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: FypDetailsData.features.length,
              itemBuilder: (_, i) {
                final feat = FypDetailsData.features[i];
                return FypFadeInUp(
                  delay: Duration(milliseconds: 60 * i),
                  child: FypGlowCard(
                    child: Row(
                      children: [
                        Text(feat['icon']!, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                feat['title']!,
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                feat['desc']!,
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 11,
                                  color: AppColors.gray,
                                  height: 1.5,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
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
