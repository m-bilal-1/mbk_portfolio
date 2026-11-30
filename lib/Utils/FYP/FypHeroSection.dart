import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

/// Hero for FypDetailsScreen: badge, title, description, a prominent
/// screenshot, and the "View GitHub" / "Back to Projects" actions.
class FypHeroSection extends StatelessWidget {
  final VoidCallback onBack;

  const FypHeroSection({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final isMobile = FypBreakpoints.isMobile(w);

        final textColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FypChip(label: FypDetailsData.badge),
            const SizedBox(height: 18),
            Text(
              FypDetailsData.title,
              style: GoogleFonts.spaceGrotesk(
                fontSize: isMobile ? 26 : 40,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              FypDetailsData.heroDescription,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 14,
                color: AppColors.gray,
                height: 1.8,
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _HeroButton(
                  label: 'Back to Projects',
                  filled: false,
                  icon: CupertinoIcons.arrow_left,
                  onTap: onBack,
                  fullWidth: isMobile,
                ),
                if (FypDetailsData.apkUrl != null)
                  _HeroButton(
                    label: 'Download App',
                    filled: true,
                    icon: CupertinoIcons.cloud_download,
                    onTap: () => launchUrl(
                      Uri.parse(FypDetailsData.downloadPageUrl),
                      webOnlyWindowName: '_self',
                    ),
                    fullWidth: isMobile,
                  ),
                if (FypDetailsData.githubUrl != null)
                  _HeroButton(
                    label: 'View GitHub',
                    filled: true,
                    icon: CupertinoIcons.arrow_up_right,
                    onTap: () =>
                        launchUrl(Uri.parse(FypDetailsData.githubUrl!)),
                    fullWidth: isMobile,
                  ),
              ],
            ),
            const SizedBox(height: 14),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => launchUrl(
                  Uri.parse(FypDetailsData.downloadPageUrl),
                  webOnlyWindowName: '_self',
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(CupertinoIcons.link,
                        size: 14, color: AppColors.accent),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        FypDetailsData.downloadPageUrl,
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 13,
                          color: AppColors.accent,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );

        final image = ClipRRect(
          borderRadius: AppRadius.controlR,
          child: AspectRatio(
            aspectRatio: 16 / 10,
            child: Image.asset(
              FypDetailsData.images.first,
              fit: BoxFit.cover,
            ),
          ),
        );

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 24 : 40),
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
                    image,
                    const SizedBox(height: 24),
                    textColumn,
                  ],
                )
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 5, child: textColumn),
                      const SizedBox(width: 40),
                      Expanded(flex: 4, child: image),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _HeroButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool filled;
  final bool fullWidth;
  final VoidCallback onTap;

  const _HeroButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
    this.fullWidth = false,
  });

  @override
  State<_HeroButton> createState() => _HeroButtonState();
}

class _HeroButtonState extends State<_HeroButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.filled
                ? AppColors.accentGlow.withValues(alpha: _hovered ? 0.85 : 1)
                : (_hovered
                    ? AppColors.accentGlow.withValues(alpha: 0.08)
                    : Colors.transparent),
            border: Border.all(
              color: widget.filled
                  ? Colors.transparent
                  : AppColors.accentGlow.withValues(alpha: 0.4),
            ),
            borderRadius: AppRadius.controlR,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                  color: widget.filled ? AppColors.onAccentGlow : AppColors.text,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                widget.icon,
                size: 14,
                color: widget.filled ? AppColors.onAccentGlow : AppColors.text,
              ),
            ],
          ),
        ),
      ),
    );

    return widget.fullWidth ? SizedBox(width: double.infinity, child: content) : content;
  }
}
