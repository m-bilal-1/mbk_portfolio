import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Utils/AppColors.dart';

/// Breakpoints shared by every FYP details widget.
/// mobile < 768, tablet 768–1199, desktop >= 1200 (per spec).
class FypBreakpoints {
  static bool isMobile(double w) => w < 768;
  static bool isTablet(double w) => w >= 768 && w < 1200;
  static bool isDesktop(double w) => w >= 1200;
}

/// Small uppercase eyebrow label used above every section
/// ("KEY FEATURES", "PROJECT OVERVIEW", etc.) — same style as
/// the "KEY FEATURES" label already used in FypSection.dart.
class FypSectionLabel extends StatelessWidget {
  final String label;
  const FypSectionLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: GoogleFonts.spaceGrotesk(
        fontSize: 11,
        color: AppColors.gray,
        letterSpacing: 3,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

/// Generic bordered/glow card matching the hover style already used for
/// _FypFeatureCard. Reused everywhere so every new section looks identical.
class FypGlowCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool enableHover;

  const FypGlowCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.enableHover = true,
  });

  @override
  State<FypGlowCard> createState() => _FypGlowCardState();
}

class _FypGlowCardState extends State<FypGlowCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: (widget.enableHover && _hovered)
              ? Color.alphaBlend(
                  AppColors.accentGlow.withValues(alpha: 0.05), AppColors.cardBg)
              : AppColors.cardBg,
          border: Border.all(
            color: (widget.enableHover && _hovered)
                ? AppColors.accentGlow.withValues(alpha: 0.35)
                : AppColors.border,
          ),
          borderRadius: AppRadius.cardR,
        ),
        child: widget.child,
      ),
    );
  }
}

/// Small pill/chip, matching the tech-chip style already used in
/// FypSection.dart's hero card.
class FypChip extends StatelessWidget {
  final String label;
  final Color? color;
  const FypChip({super.key, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.accentGlow;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.1),
        border: Border.all(color: c.withValues(alpha: 0.25)),
        borderRadius: AppRadius.pillR,
      ),
      child: Text(
        label,
        style: GoogleFonts.spaceGrotesk(
          fontSize: 11.5,
          color: c,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Arrow/connector between pipeline or architecture steps.
/// Points down when vertical (mobile) and right when horizontal (desktop).
class FypStepConnector extends StatelessWidget {
  final bool vertical;
  const FypStepConnector({super.key, this.vertical = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: vertical
          ? const EdgeInsets.symmetric(vertical: 4)
          : const EdgeInsets.symmetric(horizontal: 4),
      child: Icon(
        vertical ? CupertinoIcons.arrow_down : CupertinoIcons.arrow_right,
        size: 16,
        color: AppColors.accentGlow.withValues(alpha: 0.6),
      ),
    );
  }
}

/// One step in a pipeline/architecture diagram — a small numbered/labelled
/// glow card. Used by RagPipelineSection, RagArchitectureSection and
/// ProjectArchitectureSection so all three diagrams look consistent.
class FypStepCard extends StatelessWidget {
  final int index;
  final String label;
  final bool compact;

  const FypStepCard({
    super.key,
    required this.index,
    required this.label,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return FypGlowCard(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 14 : 18,
        vertical: compact ? 10 : 14,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.accentGlow.withValues(alpha: 0.12),
              border: Border.all(color: AppColors.accentGlow.withValues(alpha: 0.4)),
              shape: BoxShape.circle,
            ),
            child: Text(
              '${index + 1}',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.accentGlow,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 12.5,
                color: AppColors.text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Lightweight, dependency-free entrance animation (fade + slide-up).
/// Wrap any widget in this to get the subtle "fade-in / slide-up" motion
/// requested across the FYP details page without pulling in a new package.
class FypFadeInUp extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;

  const FypFadeInUp({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 450),
  });

  @override
  State<FypFadeInUp> createState() => _FypFadeInUpState();
}

class _FypFadeInUpState extends State<FypFadeInUp> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: widget.duration,
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : const Offset(0, 0.08),
        duration: widget.duration,
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
