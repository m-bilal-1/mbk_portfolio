import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

 import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

class ProjectArchitectureSection extends StatelessWidget {
  const ProjectArchitectureSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = !FypBreakpoints.isMobile(constraints.maxWidth);
        final steps = FypDetailsData.appArchitecture;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'Project Architecture'),
            const SizedBox(height: 20),
            horizontal
                ? SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < steps.length; i++) ...[
                          if (i > 0) const FypStepConnector(vertical: false),
                          FypFadeInUp(
                            delay: Duration(milliseconds: 60 * i),
                            child: FypStepCard(index: i, label: steps[i]),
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
            const SizedBox(height: 16),
            Text(
              FypDetailsData.appArchitectureNote,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 12.5,
                color: AppColors.gray,
                height: 1.7,
              ),
            ),
          ],
        );
      },
    );
  }
}
