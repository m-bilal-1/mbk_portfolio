import 'package:flutter/cupertino.dart';

import '../../Models/fyp_models.dart';
import 'FypShared.dart';

/// "How the RAG System Works" — the underlying data-flow architecture,
/// as opposed to RagPipelineSection which is the user-facing pipeline.
class RagArchitectureSection extends StatelessWidget {
  const RagArchitectureSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = !FypBreakpoints.isMobile(constraints.maxWidth);
        final steps = FypDetailsData.ragArchitecture;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'How the RAG System Works'),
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
