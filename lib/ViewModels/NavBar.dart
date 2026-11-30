
// ─── NAVIGATION BAR ───────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Utils/AppColors.dart';

const _navItems = [
  ['home', 'Home'],
  ['experience', 'Experience'],
  ['projects', 'Projects'],
  ['fyp', 'FYP'],
  ['skills', 'Skills'],
  ['contactform', 'Contact'],
];

/// The "Contact" link covers both contact sections at the bottom.
bool _isActive(String key, String active) => key == active;

class NavBar extends StatelessWidget {
  final bool solid;
  final String active;
  final void Function(String) onTap;

  /// Page scroll progress (0..1), drawn as a thin bar under the nav.
  final ValueListenable<double> progress;

  const NavBar({
    super.key,
    required this.solid,
    required this.active,
    required this.onTap,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 900;

    final bar = AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: solid ? AppColors.bg.withValues(alpha: 0.92) : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: solid ? AppColors.border : Colors.transparent,
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kContentMaxWidth + 112),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 20 : 56,
                vertical: 14,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () => onTap('home'),
                        child: Text(
                          'MBK.DEV',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (!isMobile) ...[
                    for (final item in _navItems)
                      _NavItem(
                        label: item[1],
                        isActive: _isActive(item[0], active),
                        onTap: () => onTap(item[0]),
                      ),
                    const SizedBox(width: 20),
                    const ThemeToggleButton(),
                  ] else ...[
                    const ThemeToggleButton(),
                    const SizedBox(width: 8),
                    _MobileMenu(onTap: onTap, active: active),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        bar,
        ValueListenableBuilder<double>(
          valueListenable: progress,
          builder: (_, value, __) => Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: value,
              child: Container(height: 2, color: AppColors.accentGlow),
            ),
          ),
        ),
      ],
    );
  }
}

/// Sun/moon button that switches between light and dark mode.
class ThemeToggleButton extends StatefulWidget {
  const ThemeToggleButton({super.key});

  @override
  State<ThemeToggleButton> createState() => _ThemeToggleButtonState();
}

class _ThemeToggleButtonState extends State<ThemeToggleButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final dark = AppColors.isDark;
    return Tooltip(
      message: dark ? 'Switch to light mode' : 'Switch to dark mode',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: AppColors.toggle,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _hovered ? AppColors.surface : Colors.transparent,
              border: Border.all(color: AppColors.border),
              borderRadius: AppRadius.controlR,
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, anim) => RotationTransition(
                turns: Tween(begin: 0.75, end: 1.0).animate(anim),
                child: FadeTransition(opacity: anim, child: child),
              ),
              child: Icon(
                dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                key: ValueKey(dark),
                size: 18,
                color: AppColors.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.isActive || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 13,
                  fontWeight: widget.isActive ? FontWeight.w600 : FontWeight.w500,
                  color: highlighted ? AppColors.text : AppColors.gray,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: widget.isActive ? 16 : 0,
                decoration: BoxDecoration(
                  color: AppColors.accentGlow,
                  borderRadius: AppRadius.pillR,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenu extends StatefulWidget {
  final void Function(String) onTap;
  final String active;
  const _MobileMenu({required this.onTap, required this.active});

  @override
  State<_MobileMenu> createState() => _MobileMenuState();
}

class _MobileMenuState extends State<_MobileMenu> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => setState(() => _open = !_open),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: AppRadius.controlR,
            ),
            child: Icon(
              _open ? Icons.close_rounded : Icons.menu_rounded,
              color: AppColors.text,
              size: 20,
            ),
          ),
        ),
        if (_open) ...[
          const SizedBox(height: 10),
          Container(
            width: 200,
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              border: Border.all(color: AppColors.border),
              borderRadius: AppRadius.cardR,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: AppColors.isDark ? 0.4 : 0.08),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final item in _navItems)
                  GestureDetector(
                    onTap: () {
                      setState(() => _open = false);
                      widget.onTap(item[0]);
                    },
                    child: Container(
                      color: Colors.transparent,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Text(
                        item[1],
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 14,
                          fontWeight: _isActive(item[0], widget.active)
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: _isActive(item[0], widget.active)
                              ? AppColors.text
                              : AppColors.gray,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
