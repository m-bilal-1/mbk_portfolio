import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'AppColors.dart';

/// Copies [text] and confirms it with a short toast at the bottom.
Future<void> copyWithToast(BuildContext context, String text, String what) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (!context.mounted) return;
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      width: 320,
      duration: const Duration(seconds: 2),
      backgroundColor: AppColors.text,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.controlR),
      content: Row(
        children: [
          Icon(Icons.check_circle_rounded, size: 18, color: AppColors.bg),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$what copied to clipboard',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.bg,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Small square icon button that copies [text] when tapped.
class CopyButton extends StatefulWidget {
  final String text;
  final String what;
  final double size;

  const CopyButton({
    super.key,
    required this.text,
    required this.what,
    this.size = 30,
  });

  @override
  State<CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<CopyButton> {
  bool _hovered = false;
  bool _done = false;

  Future<void> _copy() async {
    await copyWithToast(context, widget.text, widget.what);
    if (!mounted) return;
    setState(() => _done = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _done = false);
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Copy ${widget.what.toLowerCase()}',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: _copy,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: _hovered ? AppColors.surface : Colors.transparent,
              border: Border.all(color: AppColors.border),
              borderRadius: AppRadius.controlR,
            ),
            child: Icon(
              _done ? Icons.check_rounded : Icons.copy_rounded,
              size: widget.size * 0.47,
              color: _done ? AppColors.success : AppColors.gray,
            ),
          ),
        ),
      ),
    );
  }
}
