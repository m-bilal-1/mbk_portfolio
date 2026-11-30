import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Utils/AppColors.dart';
import '../ViewModels/SectionWrapper.dart';
import 'FYP/FypFeatureGrid.dart';
import 'FYP/FypProjectCard.dart';

/// On-page "Final Year Project" section (e.g. shown on the Home page).
/// The featured card + hero content now live in FypProjectCard so the
/// exact same visuals can be reused on the Projects page without
/// duplicating the layout code (see FypProjectCard.dart).
class FypSection extends StatelessWidget {
  const FypSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: SectionWrapper(
        sectionNum: '04',
        title: 'Final Year Project',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Featured hero card (image gallery + info + actions) ────────
            const FypProjectCard(),

            const SizedBox(height: 32),

            // ── Key Features (shared, reusable grid) ────────────────────────
            const FypFeatureGrid(),

            const SizedBox(height: 32),

            // ── Future Scope strip ─────────────────────────────────────────
            Text(
              'FUTURE SCOPE',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 11,
                color: AppColors.gray,
                letterSpacing: 3,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                _FutureBadge(icon: Icons.storefront_outlined, label: 'Play Store Release'),
                _FutureBadge(icon: Icons.memory_rounded, label: 'Vertex AI / TFLite'),
                _FutureBadge(icon: Icons.watch_outlined, label: 'IoT Wearable Support'),
                _FutureBadge(icon: Icons.devices_outlined, label: 'iOS + Web Dashboard'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FutureBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FutureBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: AppRadius.pillR,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.accentGlow),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 13,
              color: AppColors.accent,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
