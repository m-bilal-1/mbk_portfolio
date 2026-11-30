// ─── FOOTER ───────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Models/PortfolioData.dart';
import '../Utils/AppColors.dart';

const _footerLinks = [
  ['experience', 'Experience'],
  ['projects', 'Projects'],
  ['fyp', 'FYP'],
  ['skills', 'Skills'],
  ['contactform', 'Contact'],
];

class FooterWidget extends StatelessWidget {
  /// Scrolls the page to a section id.
  final void Function(String section) onNavigate;

  const FooterWidget({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    final brand = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'MBK.DEV',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: 300,
          child: Text(
            'Flutter developer building fast, polished cross-platform apps.',
            style: GoogleFonts.spaceGrotesk(
              fontSize: 13,
              color: AppColors.gray,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SocialButton(
              icon: Icons.email_outlined,
              tooltip: 'Email',
              url: 'mailto:${PortfolioData.email}',
            ),
            const SizedBox(width: 10),
            _SocialButton(
              icon: Icons.work_outline_rounded,
              tooltip: 'LinkedIn',
              url: PortfolioData.linkedin,
            ),
            const SizedBox(width: 10),
            _SocialButton(
              icon: Icons.code_rounded,
              tooltip: 'GitHub',
              url: PortfolioData.github,
            ),
            const SizedBox(width: 10),
            _SocialButton(
              icon: Icons.phone_outlined,
              tooltip: 'Call',
              url: 'tel:${PortfolioData.phone}',
            ),
          ],
        ),
      ],
    );

    final links = Wrap(
      spacing: 28,
      runSpacing: 12,
      children: [
        for (final l in _footerLinks)
          _FooterLink(label: l[1], onTap: () => onNavigate(l[0])),
      ],
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 56,
        vertical: isMobile ? 40 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kContentMaxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isMobile) ...[
                brand,
                const SizedBox(height: 32),
                links,
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    brand,
                    const Spacer(),
                    Flexible(child: links),
                  ],
                ),
              const SizedBox(height: 36),
              Container(height: 1, color: AppColors.border),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 24,
                runSpacing: 12,
                children: [
                  Text(
                    '© ${DateTime.now().year} ${PortfolioData.name}. Built with Flutter.',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 12,
                      color: AppColors.gray,
                    ),
                  ),
                  _FooterLink(
                    label: 'Back to top',
                    icon: Icons.arrow_upward_rounded,
                    onTap: () => onNavigate('home'),
                  ),
                ],
              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;

  const _FooterLink({required this.label, required this.onTap, this.icon});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = _hovered ? AppColors.text : AppColors.gray;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
            if (widget.icon != null) ...[
              const SizedBox(width: 6),
              Icon(widget.icon, size: 14, color: color),
            ],
          ],
        ),
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final String url;

  const _SocialButton({
    required this.icon,
    required this.tooltip,
    required this.url,
  });

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: () => launchUrl(Uri.parse(widget.url)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.accentGlow.withValues(alpha: 0.12)
                  : AppColors.cardBg,
              border: Border.all(
                color: _hovered
                    ? AppColors.accentGlow.withValues(alpha: 0.5)
                    : AppColors.border,
              ),
              borderRadius: AppRadius.controlR,
            ),
            child: Icon(
              widget.icon,
              size: 17,
              color: _hovered ? AppColors.accentGlow : AppColors.text,
            ),
          ),
        ),
      ),
    );
  }
}
