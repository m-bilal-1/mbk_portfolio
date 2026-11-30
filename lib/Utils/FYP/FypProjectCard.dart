import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import '../../ViewModels/FypSection.dart';
import 'FypShared.dart';

/// The large, featured FYP card — image gallery preview on one side,
/// project info + actions on the other (stacked on mobile).
///
/// Use this on your Projects page grid, e.g.:
///
///   GridView / Column(
///     children: [
///       const FypProjectCard(),
///       ...otherProjects.map((p) => ProjectCard(p)),
///     ],
///   )
///
/// It's also reused inside FypSection.dart's hero card so the two places
/// that show the FYP always stay visually identical.
class FypProjectCard extends StatelessWidget {
  const FypProjectCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = FypBreakpoints.isMobile(constraints.maxWidth);

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 24 : 36),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.alphaBlend(AppColors.accentGlow.withValues(alpha: 0.08), AppColors.cardBg),
                AppColors.cardBg,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: AppColors.accentGlow.withValues(alpha: 0.25)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Images(isMobile: true),
                    const SizedBox(height: 24),
                    _Info(isMobile: true),
                  ],
                )
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 6, child: _Info(isMobile: false)),
                      const SizedBox(width: 36),
                      Expanded(flex: 4, child: _Images(isMobile: false)),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _Info extends StatelessWidget {
  final bool isMobile;
  const _Info({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
              ),
            ),
            Text(
              '${FypDetailsData.status} · ${FypDetailsData.year}',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 11,
                color: AppColors.gray,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(width: 12),
            FypChip(label: FypDetailsData.badge),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          FypDetailsData.title,
          style: GoogleFonts.spaceGrotesk(
            fontSize: isMobile ? 19 : 26,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          FypDetailsData.cardDescription,
          style: GoogleFonts.spaceGrotesk(
            fontSize: 13.5,
            color: AppColors.gray,
            height: 1.8,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: FypDetailsData.techChips.map((t) => FypChip(label: t)).toList(),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (FypDetailsData.apkUrl != null)
              _ActionButton(
                label: 'Download App',
                filled: true,
                fullWidth: isMobile,
                onTap: () => launchUrl(
                  Uri.parse(FypDetailsData.downloadPageUrl),
                  webOnlyWindowName: '_self',
                ),
              ),
            _ActionButton(
              label: 'View FYP Details',
              filled: false,
              fullWidth: isMobile,
              onTap: () => Navigator.push(
                context,
                CupertinoPageRoute(builder: (_) => const FypDetailsScreen()),
              ),
            ),
            if (FypDetailsData.githubUrl != null)
              _ActionButton(
                label: 'GitHub',
                filled: false,
                fullWidth: isMobile,
                onTap: () => launchUrl(Uri.parse(FypDetailsData.githubUrl!)),
              ),
          ],
        ),
      ],
    );
  }
}

class _Images extends StatelessWidget {
  final bool isMobile;
  const _Images({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final images = FypDetailsData.images;
    if (isMobile) {
      return ClipRRect(
        borderRadius: AppRadius.controlR,
        child: AspectRatio(
          aspectRatio: 16 / 10,
          child: Image.asset(images.first, fit: BoxFit.cover),
        ),
      );
    }
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 28, top: 28),
          child: ClipRRect(
            borderRadius: AppRadius.controlR,
            child: AspectRatio(
              aspectRatio: 9 / 16,
              child: Image.asset(images.first, fit: BoxFit.cover),
            ),
          ),
        ),
        Positioned(
          left: 0,
          top: 0,
          width: 140,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              border: Border.all(color: AppColors.accentGlow.withValues(alpha: 0.4)),
              borderRadius: AppRadius.controlR,
            ),
            padding: const EdgeInsets.all(4),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: AspectRatio(
                aspectRatio: 9 / 16,
                child: Image.asset(images.last, fit: BoxFit.cover),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatefulWidget {
  final String label;
  final bool filled;
  final bool fullWidth;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.filled,
    required this.onTap,
    this.fullWidth = false,
  });

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final content = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.filled
                ? AppColors.accentGlow.withValues(alpha: _hovered ? 0.85 : 1)
                : (_hovered ? AppColors.accentGlow.withValues(alpha: 0.08) : Colors.transparent),
            border: Border.all(
              color: widget.filled ? Colors.transparent : AppColors.accentGlow.withValues(alpha: 0.4),
            ),
            borderRadius: AppRadius.controlR,
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: widget.filled ? AppColors.onAccentGlow : AppColors.text,
            ),
          ),
        ),
      ),
    );

    return widget.fullWidth ? SizedBox(width: double.infinity, child: content) : content;
  }
}
