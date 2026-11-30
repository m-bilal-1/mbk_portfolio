// ─── HERO SECTION ─────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Models/PortfolioData.dart';
import '../Utils/AppColors.dart';
import 'ParticlePainter.dart';

class HeroSection extends StatefulWidget {
  /// Scrolls the page to a section id (e.g. 'projects', 'contactform').
  final void Function(String section)? onNavigate;

  const HeroSection({super.key, this.onNavigate});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late AnimationController _particleCtrl;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
    _particleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _particleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 700;
    // Never shorter than the content needs, so short/landscape screens
    // don't overflow the Spacer-based layout.
    final h = math.max(MediaQuery.of(context).size.height, isMobile ? 720.0 : 760.0);

    return SizedBox(
      height: h,
      child: Stack(
        children: [
          // Animated particle background
          AnimatedBuilder(
            animation: _particleCtrl,
            builder: (_, __) => CustomPaint(
              painter: ParticlePainter(_particleCtrl.value),
              size: Size(w, h),
            ),
          ),
          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.6, 0),
                radius: 1.2,
                colors: [AppColors.bg.withValues(alpha: 0), AppColors.bg],
              ),
            ),
          ),
          // Content
          FadeTransition(
            opacity: _fadeCtrl,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 24 : 56,
              ),
              child: Center(
              child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: kContentMaxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(flex: 3),
                  // Tagline
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.cardBg.withValues(alpha: 0.8),
                      border: Border.all(color: AppColors.border),
                      borderRadius: AppRadius.pillR,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            'Cross-platform mobile solutions',
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 12.5,
                              color: AppColors.gray,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Big title
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: _fadeCtrl,
                      curve: Curves.easeOutCubic,
                    )),
                    child: Text(
                      'FLUTTER',
                      style: GoogleFonts.bebasNeue(
                        fontSize: isMobile ? 80 : 140,
                        color: AppColors.text,
                        height: 0.9,
                        letterSpacing: isMobile ? 4 : 8,
                      ),
                    ),
                  ),
                  Text(
                    'DEVELOPER',
                    style: GoogleFonts.bebasNeue(
                      fontSize: isMobile ? 80 : 140,
                      color: AppColors.gray.withValues(alpha: 0.45),
                      height: 0.9,
                      letterSpacing: isMobile ? 4 : 8,
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Name & intro
                  Text(
                    PortfolioData.name,
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: isMobile ? 15 : 18,
                      color: AppColors.accent,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: isMobile ? w - 48 : 560,
                    child: Text(
                      PortfolioData.intro,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: isMobile ? 14 : 15.5,
                        color: AppColors.gray,
                        height: 1.75,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  // CTA buttons
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    children: [
                      _HeroButton(
                        label: 'Explore my work',
                        icon: Icons.arrow_forward_rounded,
                        filled: true,
                        onTap: () => widget.onNavigate?.call('projects'),
                      ),
                      _HeroButton(
                        label: 'Contact me',
                        icon: Icons.mail_outline_rounded,
                        filled: false,
                        onTap: () => widget.onNavigate?.call('contactform'),
                      ),
                    ],
                  ),
                  const Spacer(flex: 2),
                  // Bottom stats
                  if (!isMobile)
                    Row(
                      children: [
                        _StatBadge(value: '2+', label: 'Internships'),
                        Container(
                          width: 1,
                          height: 32,
                          color: AppColors.border,
                          margin:
                          const EdgeInsets.symmetric(horizontal: 28),
                        ),
                        _StatBadge(value: '4+', label: 'Projects Built'),
                        Container(
                          width: 1,
                          height: 32,
                          color: AppColors.border,
                          margin:
                          const EdgeInsets.symmetric(horizontal: 28),
                        ),
                        _StatBadge(value: 'BS', label: 'CS – Exp. 2026'),
                      ],
                    ),
                  const SizedBox(height: 48),
                ],
              ),
              ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _HeroButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  const _HeroButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  State<_HeroButton> createState() => _HeroButtonState();
}

class _HeroButtonState extends State<_HeroButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          decoration: BoxDecoration(
            color: widget.filled
                ? AppColors.accentGlow.withValues(alpha: _hovered ? 0.88 : 1)
                : (_hovered ? AppColors.surface : Colors.transparent),
            border: Border.all(
              color: widget.filled ? AppColors.accentGlow : AppColors.border,
            ),
            borderRadius: AppRadius.controlR,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: widget.filled ? AppColors.onAccentGlow : AppColors.text,
                ),
              ),
              const SizedBox(width: 10),
              AnimatedSlide(
                duration: const Duration(milliseconds: 200),
                offset: Offset(_hovered ? 0.15 : 0, 0),
                child: Icon(widget.icon, size: 17, color: widget.filled ? AppColors.onAccentGlow : AppColors.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String value, label;
  const _StatBadge({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: GoogleFonts.bebasNeue(
            fontSize: 34,
            color: AppColors.text,
            letterSpacing: 1.5,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.spaceGrotesk(
            fontSize: 12.5,
            color: AppColors.gray,
          ),
        ),
      ],
    );
  }
}

