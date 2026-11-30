// ─── HERO SECTION ─────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Models/PortfolioData.dart';
import '../Utils/AppColors.dart';
import '../Utils/Clipboard.dart';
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
  Timer? _roleTimer;
  int _role = 0;

  @override
  void initState() {
    super.initState();
    _roleTimer = Timer.periodic(const Duration(milliseconds: 2600), (_) {
      if (mounted) {
        setState(() => _role = (_role + 1) % PortfolioData.roles.length);
      }
    });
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
    _roleTimer?.cancel();
    _fadeCtrl.dispose();
    _particleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 700;
    final showCard = w >= 1100;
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
              child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
              Expanded(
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
                            'Available for work',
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
                  const SizedBox(height: 10),
                  // Rotating "what I build" line
                  Row(
                    children: [
                      Container(
                        width: 18,
                        height: 2,
                        margin: const EdgeInsets.only(right: 10),
                        color: AppColors.accentGlow,
                      ),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 450),
                          transitionBuilder: (child, anim) => FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.5),
                                end: Offset.zero,
                              ).animate(anim),
                              child: child,
                            ),
                          ),
                          layoutBuilder: (current, previous) => Stack(
                            alignment: Alignment.centerLeft,
                            children: [...previous, if (current != null) current],
                          ),
                          child: Text(
                            PortfolioData.roles[_role],
                            key: ValueKey(_role),
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: isMobile ? 14 : 16,
                              color: AppColors.accentGlow,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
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
                  Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runSpacing: 16,
                      children: [
                        _StatBadge(value: '2+', label: 'Internships'),
                        Container(
                          width: 1,
                          height: 32,
                          color: AppColors.border,
                          margin: EdgeInsets.symmetric(
                              horizontal: isMobile ? 18 : 28),
                        ),
                        _StatBadge(value: '4+', label: 'Projects Built'),
                        Container(
                          width: 1,
                          height: 32,
                          color: AppColors.border,
                          margin: EdgeInsets.symmetric(
                              horizontal: isMobile ? 18 : 28),
                        ),
                        _StatBadge(value: 'BS', label: 'CS – Exp. 2026'),
                      ],
                    ),
                  const SizedBox(height: 48),
                ],
              ),
              ),
              if (showCard) ...[
                const SizedBox(width: 48),
                const SizedBox(width: 380, child: _ProfileCard()),
              ],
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


/// Card on the right of the hero (wide screens): who I am, availability,
/// quick facts and one-tap contact actions.
class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: AppColors.cardBg.withValues(alpha: 0.92),
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: AppColors.isDark ? 0.45 : 0.08),
            blurRadius: 40,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.accentGlow,
                      AppColors.accentGlow.withValues(alpha: 0.2),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBg,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'MBK',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accentGlow,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      PortfolioData.name,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      PortfolioData.title,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 13,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.1),
              border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
              borderRadius: AppRadius.controlR,
            ),
            child: Row(
              children: [
                _PulseDot(color: AppColors.success),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Open to full-time roles and freelance work',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.readable(AppColors.success),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _fact(Icons.location_on_outlined, 'Location', PortfolioData.location),
          _fact(Icons.school_outlined, 'Education', 'BS Computer Science, 2026'),
          _fact(Icons.layers_outlined, 'Stack', 'Flutter, Dart, Firebase'),
          _fact(Icons.auto_awesome_outlined, 'Focus', 'Mobile apps with AI features'),
          const SizedBox(height: 18),
          Container(height: 1, color: AppColors.border),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  PortfolioData.email,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const CopyButton(text: PortfolioData.email, what: 'Email'),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _CardAction(
                  icon: Icons.work_outline_rounded,
                  label: 'LinkedIn',
                  onTap: () => launchUrl(Uri.parse(PortfolioData.linkedin)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _CardAction(
                  icon: Icons.code_rounded,
                  label: 'GitHub',
                  onTap: () => launchUrl(Uri.parse(PortfolioData.github)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _fact(IconData icon, String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Icon(icon, size: 16, color: AppColors.gray),
            const SizedBox(width: 10),
            SizedBox(
              width: 78,
              child: Text(
                label,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 12.5,
                  color: AppColors.gray,
                ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
            ),
          ],
        ),
      );
}

class _CardAction extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CardAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_CardAction> createState() => _CardActionState();
}

class _CardActionState extends State<_CardAction> {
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
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.surface : Colors.transparent,
            border: Border.all(color: AppColors.border),
            borderRadius: AppRadius.controlR,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, size: 16, color: AppColors.text),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Status dot with a soft pulsing ring.
class _PulseDot extends StatefulWidget {
  final Color color;
  const _PulseDot({required this.color});

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 16,
      height: 16,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) => Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 6 + 10 * _c.value,
              height: 6 + 10 * _c.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color.withValues(alpha: 0.35 * (1 - _c.value)),
              ),
            ),
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
