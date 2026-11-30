import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

/// Filled "Download App" button that opens a project's download page
/// in the same tab. Used on project cards and project detail pages.
class DownloadAppButton extends StatefulWidget {
  final String url;
  final Color color;

  /// Smaller version for use inside project grid cards.
  final bool compact;

  const DownloadAppButton({
    super.key,
    required this.url,
    required this.color,
    this.compact = false,
  });

  @override
  State<DownloadAppButton> createState() => _DownloadAppButtonState();
}

class _DownloadAppButtonState extends State<DownloadAppButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final compact = widget.compact;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => launchUrl(
          Uri.parse(widget.url),
          webOnlyWindowName: '_self',
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 12 : 22,
            vertical: compact ? 7 : 14,
          ),
          decoration: BoxDecoration(
            color: widget.color.withValues(alpha: _hovered ? 0.88 : 1),
            borderRadius: BorderRadius.circular(compact ? 8 : 10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.download_rounded,
                  size: compact ? 14 : 18, color: Colors.white),
              SizedBox(width: compact ? 6 : 10),
              Text(
                compact ? 'Download app' : 'Download for Android',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: compact ? 12 : 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
