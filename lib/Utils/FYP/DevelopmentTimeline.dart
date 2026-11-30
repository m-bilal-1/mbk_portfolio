import 'package:flutter/cupertino.dart';

 import '../../Models/fyp_models.dart';
import 'FypShared.dart';

class DevelopmentTimeline extends StatelessWidget {
  const DevelopmentTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = !FypBreakpoints.isMobile(constraints.maxWidth);
        final steps = FypDetailsData.timeline;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'Development Process'),
            const SizedBox(height: 20),
            horizontal
                ? SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < steps.length; i++) ...[
                          if (i > 0) const FypStepConnector(vertical: false),
                          FypFadeInUp(
                            delay: Duration(milliseconds: 50 * i),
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
                          delay: Duration(milliseconds: 50 * i),
                          child: SizedBox(
                            width: double.infinity,
                            child: FypStepCard(index: i, label: steps[i]),
                          ),
                        ),
                      ],
                    ],
                  ),
          ],
        );
      },
    );
  }
}
