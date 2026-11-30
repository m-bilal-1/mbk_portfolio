import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors, Dialog, InteractiveViewer;

import '../../Models/fyp_models.dart';
import '../../Utils/AppColors.dart';
import 'FypShared.dart';

/// Responsive showcase for the project screenshots: side-by-side on
/// desktop/tablet, stacked on mobile. Tapping an image opens a simple
/// fullscreen lightbox (pinch/scroll to zoom via InteractiveViewer).
class FypImageGallery extends StatelessWidget {
  final List<String> images;

  const FypImageGallery({super.key, this.images = FypDetailsData.images});

  void _openLightbox(BuildContext context, String path) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'close',
      barrierColor: Colors.black.withValues(alpha: 0.9),
      pageBuilder: (_, __, ___) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(24),
        child: InteractiveViewer(
          child: Image.asset(path, fit: BoxFit.contain),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = FypBreakpoints.isMobile(constraints.maxWidth);

        final tiles = images
            .map(
              (path) => _GalleryTile(
                path: path,
                onTap: () => _openLightbox(context, path),
              ),
            )
            .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FypSectionLabel(label: 'Project Showcase'),
            const SizedBox(height: 20),
            isMobile
                ? Column(
                    children: tiles
                        .map((t) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: t,
                            ))
                        .toList(),
                  )
                : Row(
                    children: [
                      for (int i = 0; i < tiles.length; i++) ...[
                        if (i > 0) const SizedBox(width: 16),
                        Expanded(child: tiles[i]),
                      ],
                    ],
                  ),
          ],
        );
      },
    );
  }
}

class _GalleryTile extends StatefulWidget {
  final String path;
  final VoidCallback onTap;
  const _GalleryTile({required this.path, required this.onTap});

  @override
  State<_GalleryTile> createState() => _GalleryTileState();
}

class _GalleryTileState extends State<_GalleryTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: _hovered
                  ? AppColors.accentGlow.withValues(alpha: 0.4)
                  : AppColors.border,
            ),
            borderRadius: AppRadius.cardR,
            color: AppColors.cardBg,
          ),
          padding: const EdgeInsets.all(6),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: AspectRatio(
              aspectRatio: 9 / 16,
              child: AnimatedScale(
                scale: _hovered ? 1.03 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: Image.asset(widget.path, fit: BoxFit.cover),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
