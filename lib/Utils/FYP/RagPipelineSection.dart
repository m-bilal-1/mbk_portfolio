import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

/// "AI + RAG System" — the highlight section of the FYP details page.
class RagPipelineSection extends StatelessWidget {
  const RagPipelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final horizontal = !FypBreakpoints.isMobile(w);
        final steps = FypDetailsData.ragPipeline;

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.accentGlow.withValues(alpha: 0.08),
                AppColors.cardBg,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: AppColors.accentGlow.withValues(alpha: 0.25)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FypSectionLabel(label: 'AI + RAG System'),
              const SizedBox(height: 16),
              Text(
                FypDetailsData.ragExplainer,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 13,
                  color: AppColors.gray,
                  height: 1.8,
                ),
              ),
              const SizedBox(height: 28),

              // ── Pipeline ──────────────────────────────────────────
              horizontal
                  ? SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (int i = 0; i < steps.length; i++) ...[
                            if (i > 0) const FypStepConnector(vertical: false),
                            FypFadeInUp(
                              delay: Duration(milliseconds: 60 * i),
                              child: FypStepCard(
                                index: i,
                                label: steps[i],
                                compact: true,
                              ),
                            ),
                          ],
                        ],
                      ),
                    )
                  : Column(
                      children: [
                        for (int i = 0; i < steps.length; i++) ...[
                          if (i > 0) const FypStepConnector(vertical: true),
                          FypFadeInUp(
                            delay: Duration(milliseconds: 60 * i),
                            child: SizedBox(
                              width: double.infinity,
                              child: FypStepCard(index: i, label: steps[i]),
                            ),
                          ),
                        ],
                      ],
                    ),

              const SizedBox(height: 24),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children:
                    FypDetailsData.ragBadges.map((b) => FypChip(label: b)).toList(),
              ),
              const SizedBox(height: 16),
              Text(
                FypDetailsData.aiDisclaimer,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: AppColors.gray.withValues(alpha: 0.8),
                  height: 1.6,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
