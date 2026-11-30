// ─── PROJECTS SECTION ─────────────────────────────────────────────────────────
// Grid of project cards; tapping a card opens ProjectDetailPage.
// Project content lives in PortfolioData.projects.

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors, Navigator, Icons;
import 'package:google_fonts/google_fonts.dart';

import '../Models/PortfolioData.dart';
import '../Utils/AppColors.dart';
import '../Utils/DownloadAppButton.dart';
import 'ProjectDetailPage.dart';
import 'SectionWrapper.dart';

// ══════════════════════════════════════════════════════════════════════════════
//  PROJECTS GRID — projects_section.dart
// ══════════════════════════════════════════════════════════════════════════════

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  static const _all = 'All';
  String _filter = _all;

  /// Filter options, in the order tags first appear in the data.
  List<String> get _filters {
    final tags = <String>[_all];
    for (final p in PortfolioData.projects) {
      for (final t in (p['tags'] as List? ?? const [])) {
        if (!tags.contains(t)) tags.add(t as String);
      }
    }
    return tags;
  }

  int _count(String tag) => tag == _all
      ? PortfolioData.projects.length
      : PortfolioData.projects
          .where((p) => (p['tags'] as List? ?? const []).contains(tag))
          .length;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 700;
    final crossAxis = isMobile ? 1 : 2;
    final visible = PortfolioData.projects
        .where((p) =>
            _filter == _all ||
            (p['tags'] as List? ?? const []).contains(_filter))
        .toList();

    return SectionWrapper(
      sectionNum: '03',
      title: 'Projects',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final f in _filters)
                _FilterChip(
                  label: f,
                  count: _count(f),
                  selected: f == _filter,
                  onTap: () => setState(() => _filter = f),
                ),
            ],
          ),
          const SizedBox(height: 28),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: GridView.builder(
              key: ValueKey(_filter),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxis,
                // Fixed height instead of an aspect ratio, so cards don't
                // overflow when the screen is narrow.
                mainAxisExtent: 400,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemCount: visible.length,
              itemBuilder: (_, i) => _ProjectCard(data: visible[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatefulWidget {
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final sel = widget.selected;
    final fg = sel ? AppColors.onAccentGlow : AppColors.text;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: sel
                ? AppColors.accentGlow
                : (_hovered ? AppColors.surface : AppColors.cardBg),
            border: Border.all(
              color: sel ? AppColors.accentGlow : AppColors.border,
            ),
            borderRadius: AppRadius.pillR,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${widget.count}',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: fg.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Project Card (Grid Tile) ────────────────────────────────────────────────────

class _ProjectCard extends StatefulWidget {
  final Map<String, dynamic> data;
  const _ProjectCard({required this.data});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent  = AppColors.readable(widget.data['accentColor'] as Color);
    final bgImage = widget.data['bgImage'] as String?;
    final isTouch = MediaQuery.of(context).size.width < 700;
    final shots = (widget.data['images'] as List? ?? const []).length;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 220),
        offset: Offset(0, _hovered ? -0.01 : 0),
        child: GestureDetector(
          // ── Navigate to detail page ──────────────────────────────────────
          onTap: () => Navigator.push(
            context,
            CupertinoPageRoute(
              builder: (_) => ProjectDetailPage(data: widget.data),
            ),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: _hovered
                  ? Color.alphaBlend(accent.withValues(alpha: 0.05), AppColors.cardBg)
                  : AppColors.cardBg,
              border: Border.all(
                color: _hovered ? accent.withValues(alpha: 0.45) : AppColors.border,
              ),
              borderRadius: AppRadius.cardR,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                      alpha: _hovered ? (AppColors.isDark ? 0.35 : 0.08) : 0),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Stack(
              children: [
                // ── Background photo (dimmed) ──────────────────────────────
                if (bgImage != null)
                  Positioned.fill(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 280),
                      opacity: _hovered ? 0.12 : 0.0,
                      child: Image.asset(
                        bgImage,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const SizedBox(),
                      ),
                    ),
                  ),

                // ── Card content ───────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon + tech badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.12),
                              borderRadius: AppRadius.controlR,
                            ),
                            child: Icon(widget.data['icon'] as IconData,
                                color: accent, size: 24),
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.1),
                                borderRadius: AppRadius.pillR,
                              ),
                              child: Text(
                                widget.data['tech'],
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 11,
                                  color: accent,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        widget.data['title'],
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            shots > 0
                                ? Icons.photo_library_outlined
                                : Icons.hourglass_empty_rounded,
                            size: 13,
                            color: AppColors.gray,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            shots > 0
                                ? '$shots screenshot${shots == 1 ? '' : 's'}'
                                : 'Screenshots coming soon',
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 12,
                              color: AppColors.gray,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Expanded(
                        child: ClipRect(
                          child: SingleChildScrollView(
                            physics: const NeverScrollableScrollPhysics(),
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: (widget.data['points'] as List)
                              .take(3)
                              .map<Widget>((p) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 6, right: 10),
                                  child: Container(
                                    width: 3,
                                    height: 3,
                                    decoration: BoxDecoration(
                                      color: accent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    p,
                                    style: GoogleFonts.spaceGrotesk(
                                      fontSize: 13,
                                      color: AppColors.gray,
                                      height: 1.6,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ))
                              .toList(),
                            ),
                          ),
                        ),
                      ),
                      // ── "View Details" hint + optional download button ───
                      Row(
                        children: [
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 250),
                            // Touch screens have no hover, so always show it there.
                            opacity: (_hovered || isTouch) ? 1.0 : 0.75,
                            child: Row(
                              children: [
                                Text(
                                  'View details',
                                  style: GoogleFonts.spaceGrotesk(
                                    fontSize: 13,
                                    color: accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                AnimatedSlide(
                                  duration: const Duration(milliseconds: 200),
                                  offset: Offset(_hovered ? 0.25 : 0, 0),
                                  child: Icon(Icons.arrow_forward_rounded,
                                      color: accent, size: 15),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          if (widget.data['downloadUrl'] != null)
                            DownloadAppButton(
                              url: widget.data['downloadUrl'] as String,
                              color: accent,
                              compact: true,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
