
// ─── HOME SCAFFOLD ────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../Utils/AppColors.dart';
import '../Utils/FYP_section.dart';
import 'ContactSection.dart';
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
    'contact': GlobalKey(),
  };
  String _activeSection = 'home';
  bool _navSolid = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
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
                ContactSection(key: _sectionKeys['contact']),
                const FooterWidget(),
              ],
            ),
          ),
          // Floating nav
          NavBar(
            solid: _navSolid,
            active: _activeSection,
            onTap: _scrollTo,
          ),
        ],
      ),
    );
  }
}
