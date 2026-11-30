
// ─── HOME SCAFFOLD ────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../Utils/AppColors.dart';
import '../Utils/FYP_section.dart';
import 'ContactSectionform.dart';
import 'ExperienceSection.dart';
import 'FooterWidget.dart';
import 'HeroSection.dart';
import 'NavBar.dart';
import 'ProjectsSection.dart';
import 'SkillsSection.dart';

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final _scrollController = ScrollController();

  // Keys are listed in the same order the sections appear on the page,
  // which the scroll-spy in [_onScroll] relies on.
  final _sectionKeys = {
    'home': GlobalKey(),
    'experience': GlobalKey(),
    'projects': GlobalKey(),
    'fyp': GlobalKey(),
    'skills': GlobalKey(),
    'contactform': GlobalKey(),
  };
  String _activeSection = 'home';
  bool _navSolid = false;

  /// 0..1 how far down the page the visitor has scrolled.
  final _progress = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final pos = _scrollController.position;
    _progress.value = pos.maxScrollExtent <= 0
        ? 0
        : (pos.pixels / pos.maxScrollExtent).clamp(0.0, 1.0);
    final navSolid = _scrollController.offset > 60;
    final active = _currentSection();
    // Only rebuild when something visible actually changes.
    if (navSolid != _navSolid || active != _activeSection) {
      setState(() {
        _navSolid = navSolid;
        _activeSection = active;
      });
    }
  }

  /// The last section whose top edge has scrolled past the nav bar.
  String _currentSection() {
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 4) return _sectionKeys.keys.last;

    var current = _sectionKeys.keys.first;
    for (final entry in _sectionKeys.entries) {
      final box = entry.value.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= 120) current = entry.key;
    }
    return current;
  }

  void _scrollTo(String section) {
    if (section == 'home') {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
      setState(() => _activeSection = section);
      return;
    }
    final ctx = _sectionKeys[section]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
    setState(() => _activeSection = section);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // Scrollable content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(key: _sectionKeys['home'], onNavigate: _scrollTo),
                ExperienceSection(key: _sectionKeys['experience']),
                ProjectsSection(key: _sectionKeys['projects']),
                FypSection(key: _sectionKeys['fyp']),
                SkillsSection(key: _sectionKeys['skills']),
                ContactSectionForm(key: _sectionKeys['contactform']),
                FooterWidget(onNavigate: _scrollTo),
              ],
            ),
          ),
          // Floating nav
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(
              solid: _navSolid,
              active: _activeSection,
              onTap: _scrollTo,
              progress: _progress,
            ),
          ),
          // Back-to-top button, shown once the hero is out of view.
          Positioned(
            right: 24,
            bottom: 24,
            child: _BackToTop(
              visible: _navSolid && _activeSection != 'home',
              onTap: () => _scrollTo('home'),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackToTop extends StatefulWidget {
  final bool visible;
  final VoidCallback onTap;
  const _BackToTop({required this.visible, required this.onTap});

  @override
  State<_BackToTop> createState() => _BackToTopState();
}

class _BackToTopState extends State<_BackToTop> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.visible,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: widget.visible ? 1 : 0,
        child: AnimatedSlide(
          duration: const Duration(milliseconds: 250),
          offset: Offset(0, widget.visible ? 0 : 0.4),
          child: Tooltip(
            message: 'Back to top',
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _hovered = true),
              onExit: (_) => setState(() => _hovered = false),
              child: GestureDetector(
                onTap: widget.onTap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: _hovered ? AppColors.accentGlow : AppColors.cardBg,
                    border: Border.all(
                      color: _hovered ? AppColors.accentGlow : AppColors.border,
                    ),
                    borderRadius: AppRadius.controlR,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withValues(alpha: AppColors.isDark ? 0.4 : 0.1),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.arrow_upward_rounded,
                    size: 20,
                    color: _hovered ? AppColors.onAccentGlow : AppColors.text,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
