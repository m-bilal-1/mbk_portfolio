import 'package:flutter/cupertino.dart';

import '../Utils/AppColors.dart';
import '../Utils/FYP/ChallengesSection.dart';
import '../Utils/FYP/DevelopmentTimeline.dart';
import '../Utils/FYP/FypFeatureGrid.dart';
import '../Utils/FYP/FypHeroSection.dart';
import '../Utils/FYP/FypImageGallery.dart';
import '../Utils/FYP/FypOverviewSection.dart';
import '../Utils/FYP/FypShared.dart';
import '../Utils/FYP/ProjectArchitectureSection.dart';
import '../Utils/FYP/ProjectImpactSection.dart';
import '../Utils/FYP/RagArchitectureSection.dart';
import '../Utils/FYP/RagPipelineSection.dart';
import '../Utils/FYP/TechStackSection.dart';

/// Full case-study page for the FYP. Push with:
///
///   Navigator.push(context, CupertinoPageRoute(
///     builder: (_) => const FypDetailsScreen(),
///   ));
///
/// or wire it into your router (go_router / named routes) — see the
/// integration notes for the one line to change if you use those instead.
class FypDetailsScreen extends StatelessWidget {
  const FypDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = FypBreakpoints.isMobile(constraints.maxWidth);
              final hPad = isMobile ? 20.0 : (FypBreakpoints.isTablet(constraints.maxWidth) ? 48.0 : 96.0);

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FypHeroSection(onBack: () => Navigator.of(context).pop()),
                    const SizedBox(height: 56),
                    const FypOverviewSection(),
                    const SizedBox(height: 56),
                    const FypFeatureGrid(),
                    const SizedBox(height: 56),
                    const RagPipelineSection(),
                    const SizedBox(height: 56),
                    const RagArchitectureSection(),
                    const SizedBox(height: 56),
                    const TechStackSection(),
                    const SizedBox(height: 56),
                    const ProjectArchitectureSection(),
                    const SizedBox(height: 56),
                    const FypImageGallery(),
                    const SizedBox(height: 56),
                    const ChallengesSection(),
                    const SizedBox(height: 56),
                    const DevelopmentTimeline(),
                    const SizedBox(height: 56),
                    const ProjectImpactSection(),
                    const SizedBox(height: 40),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
