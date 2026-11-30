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

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 700;
    final crossAxis = isMobile ? 1 : 2;

    return SectionWrapper(
      sectionNum: '03',
      title: 'Projects',
      child: GridView.builder(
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
        itemCount: PortfolioData.projects.length,
        itemBuilder: (_, i) => _ProjectCard(data: PortfolioData.projects[i]),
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
                      const SizedBox(height: 16),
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
