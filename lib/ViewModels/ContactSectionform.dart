import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart'
    show CircularProgressIndicator, Colors, Icons, SnackBar, SnackBarBehavior, ScaffoldMessenger, OutlineInputBorder, InputDecoration, TextFormField;
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Models/PortfolioData.dart';
import '../Utils/AppColors.dart';
import '../Utils/Clipboard.dart';
import 'SectionWrapper.dart';

// ── Contact Info Settings ───────────────────────────────────────────────────
const _toEmail = PortfolioData.email;
final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

// ══════════════════════════════════════════════════════════════════════════════

class ContactSectionForm extends StatelessWidget {
  const ContactSectionForm({super.key});

  @override
  Widget build(BuildContext context) {
    final w        = MediaQuery.of(context).size.width;
    final isMobile = w < 700;

    return Container(
      color: AppColors.surface,
      child: SectionWrapper(
        sectionNum: '06',
        title: "Let's Connect",
        child: isMobile
            ? const _ContactForm()
            : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Left: info panel ──────────────────────────────────
            Expanded(
              flex: 4,
              child: _InfoPanel(),
            ),
            const SizedBox(width: 60),
            // ── Right: form ───────────────────────────────────────
            const Expanded(
              flex: 6,
              child: _ContactForm(),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Left Info Panel ───────────────────────────────────────────────────────────

class _InfoPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Avatar + name card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color:  AppColors.cardBg,
            border: Border.all(color: AppColors.border),
            borderRadius: AppRadius.cardR,
          ),
          child: Row(
            children: [
              Container(
                width:  48,
                height: 48,
                decoration: BoxDecoration(
                  color:        AppColors.accentGlow.withValues(alpha: 0.12),
                  shape:        BoxShape.circle,
                  border:       Border.all(
                      color: AppColors.accentGlow.withValues(alpha: 0.6), width: 1.5),
                ),
                child: Center(
                  child: Text('MBK',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize:   13,
                          color:      AppColors.accentGlow,
                          fontWeight: FontWeight.w700)),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Muhammad Bilal Khan',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize:   14,
                          fontWeight: FontWeight.w700,
                          color:      AppColors.text)),
                  const SizedBox(height: 3),
                  Text('Flutter Developer',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize: 12, color: AppColors.gray)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        Text(
          "I'm open to full-time Flutter developer roles, "
              "freelance projects, and collaborations. "
              "Fill out the form and I'll get back to you shortly!",
          style: GoogleFonts.spaceGrotesk(
              fontSize: 13.5, color: AppColors.gray, height: 1.85),
        ),
        const SizedBox(height: 32),

        // Contact items
        _withCopy(
          _contactRow(Icons.email_outlined, 'EMAIL', _toEmail,
              'mailto:$_toEmail'),
          _toEmail,
          'Email',
        ),
        const SizedBox(height: 16),
        _withCopy(
          _contactRow(Icons.phone_outlined, 'PHONE', '+92 328 0150503',
              'tel:${PortfolioData.phone}'),
          PortfolioData.phone,
          'Phone number',
        ),
        const SizedBox(height: 16),
        _contactRow(Icons.work_outline_rounded, 'LINKEDIN',
            'muhammad-b-3521b82a0', PortfolioData.linkedin),
        const SizedBox(height: 16),
        _contactRow(Icons.code_rounded, 'GITHUB', 'm-bilal-1',
            PortfolioData.github),
      ],
    );
  }

  Widget _withCopy(Widget row, String text, String what) => Row(
        children: [
          Flexible(child: row),
          const SizedBox(width: 12),
          CopyButton(text: text, what: what, size: 28),
        ],
      );

  Widget _contactRow(IconData icon, String label, String value, String url) =>
      MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
        onTap: () => launchUrl(Uri.parse(url)),
        child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.accentGlow.withValues(alpha: 0.1),
              borderRadius: AppRadius.controlR,
            ),
            child: Icon(icon, color: AppColors.accentGlow, size: 17),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: GoogleFonts.spaceGrotesk(
                      fontSize: 10,
                      color:    AppColors.gray,
                      letterSpacing: 1.8)),
              const SizedBox(height: 2),
              Text(value,
                  style: GoogleFonts.spaceGrotesk(
                      fontSize:   12,
                      color:      AppColors.accent,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
        ),
      );
}

// ── Contact Form ──────────────────────────────────────────────────────────────

class _ContactForm extends StatefulWidget {
  const _ContactForm();

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey    = GlobalKey<FormState>();
  final _nameCtrl    = TextEditingController();
  final _emailCtrl   = TextEditingController();
  final _phoneCtrl   = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _msgCtrl     = TextEditingController();
  bool  _agreed      = false;
  bool  _loading     = false;
  bool  _sent        = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _subjectCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreed) {
      _showSnack('Please agree to the privacy policy.', error: true);
      return;
    }

    setState(() => _loading = true);

    // Opens the visitor's email client with the message pre-filled.
    final body = 'Name: ${_nameCtrl.text.trim()}\n'
        'Email: ${_emailCtrl.text.trim()}\n'
        'Phone: ${_phoneCtrl.text.trim()}\n\n'
        '${_msgCtrl.text.trim()}';
    final uri = Uri(
      scheme: 'mailto',
      path: _toEmail,
      query: _encodeQuery({
        'subject': _subjectCtrl.text.trim(),
        'body': body,
      }),
    );

    try {
      final opened = await launchUrl(uri);
      if (!mounted) return;
      if (!opened) {
        _showSnack('Could not open your email app. Please email $_toEmail directly.',
            error: true);
        return;
      }
      _nameCtrl.clear();
      _emailCtrl.clear();
      _phoneCtrl.clear();
      _subjectCtrl.clear();
      _msgCtrl.clear();
      setState(() {
        _sent = true;
        _agreed = false;
      });
    } catch (_) {
      if (mounted) {
        _showSnack('Could not open your email app. Please email $_toEmail directly.',
            error: true);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // Uri(queryParameters:) encodes spaces as '+', which mail clients show
  // literally, so encode with %20 instead.
  String _encodeQuery(Map<String, String> params) => params.entries
      .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
      .join('&');

  void _showSnack(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg,
            style: GoogleFonts.spaceGrotesk(color: Colors.white)),
        backgroundColor:
        error ? AppColors.error : AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.controlR),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ── Success state ──────────────────────────────────────────────────────
    if (_sent) {
      return Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color:  AppColors.cardBg,
          border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
          borderRadius: AppRadius.cardR,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_outline_rounded, size: 52, color: AppColors.success),
            const SizedBox(height: 20),
            Text('Almost Done!',
                style: GoogleFonts.bebasNeue(
                    fontSize: 32, color: AppColors.text, letterSpacing: 2)),
            const SizedBox(height: 12),
            Text("Your email app should now be open with your message. Just hit send!",
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceGrotesk(
                    fontSize: 13, color: AppColors.gray, height: 1.7)),
            const SizedBox(height: 28),
            _OutlineButton(
              label: 'Send another',
              onTap:  () => setState(() => _sent = false),
            ),
          ],
        ),
      );
    }

    // ── Form ──────────────────────────────────────────────────────────────
    return Container(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width < 700 ? 22 : 32),
      decoration: BoxDecoration(
        color:  AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: AppRadius.cardR,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Send Me a Message',
                style: GoogleFonts.spaceGrotesk(
                    fontSize:   22,
                    fontWeight: FontWeight.w700,
                    color:      AppColors.text)),
            const SizedBox(height: 6),
            Text(
              "Let me know what you're working on and I'll get back to you.",
              style: GoogleFonts.spaceGrotesk(
                  fontSize: 12.5, color: AppColors.gray, height: 1.6),
            ),
            const SizedBox(height: 28),

            // Fields
            _Field(
              label:       'FULL NAME',
              hint:        'Your full name',
              controller:  _nameCtrl,
              validator:   (v) =>
              (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            const SizedBox(height: 18),
            _Field(
              label:      'EMAIL',
              hint:       'Your email address',
              controller: _emailCtrl,
              keyboard:   TextInputType.emailAddress,
              validator:  (v) {
                if (v == null || v.trim().isEmpty) return 'Email is required';
                if (!_emailPattern.hasMatch(v.trim())) return 'Enter a valid email';
                return null;
              },
            ),
            const SizedBox(height: 18),
            _Field(
              label:      'PHONE',
              hint:       'Your phone number',
              controller: _phoneCtrl,
              keyboard:   TextInputType.phone,
              validator:  (v) =>
              (v == null || v.trim().isEmpty) ? 'Phone is required' : null,
            ),
            const SizedBox(height: 18),
            _Field(
              label:      'SUBJECT',
              hint:       'Subject',
              controller: _subjectCtrl,
              validator:  (v) =>
              (v == null || v.trim().isEmpty) ? 'Subject is required' : null,
            ),
            const SizedBox(height: 18),
            _Field(
              label:      'MESSAGE',
              hint:       'Your message',
              controller: _msgCtrl,
              maxLines:   5,
              validator:  (v) =>
              (v == null || v.trim().isEmpty) ? 'Message is required' : null,
            ),
            const SizedBox(height: 20),

            // Privacy checkbox
            GestureDetector(
              onTap: () => setState(() => _agreed = !_agreed),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width:  18,
                    height: 18,
                    margin: const EdgeInsets.only(top: 1, right: 12),
                    decoration: BoxDecoration(
                      color:  _agreed
                          ? AppColors.accentGlow
                          : Colors.transparent,
                      border: Border.all(
                        color: _agreed
                            ? AppColors.accentGlow
                            : AppColors.dimGray,
                      ),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: _agreed
                        ? Icon(Icons.check,
                        size: 12, color: AppColors.onAccentGlow)
                        : null,
                  ),
                  Expanded(
                    child: Text(
                      'I agree that my personal data will be processed in '
                          'accordance with the privacy policy.',
                      style: GoogleFonts.spaceGrotesk(
                          fontSize: 11,
                          color:    AppColors.gray,
                          height:   1.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Submit button
            SizedBox(
              width: double.infinity,
              child: _loading
                  ? Center(
                  child: CircularProgressIndicator(
                      color: AppColors.accentGlow, strokeWidth: 2))
                  : _FilledButton(
                label: 'Send message',
                onTap:  _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Reusable field ─────────────────────────────────────────────────────────────

class _Field extends StatefulWidget {
  final String label, hint;
  final TextEditingController controller;
  final TextInputType keyboard;
  final int maxLines;
  final String? Function(String?) validator;

  const _Field({
    required this.label,
    required this.hint,
    required this.controller,
    required this.validator,
    this.keyboard = TextInputType.text,
    this.maxLines  = 1,
  });

  @override
  State<_Field> createState() => _FieldState();
}

class _FieldState extends State<_Field> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${widget.label} *',
          style: GoogleFonts.spaceGrotesk(
              fontSize:      11.5,
              color:         AppColors.gray,
              letterSpacing: 1,
              fontWeight:    FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Focus(
          child: TextFormField(
            controller:  widget.controller,
            keyboardType: widget.keyboard,
            maxLines:    widget.maxLines,
            validator:   widget.validator,
            style: GoogleFonts.spaceGrotesk(
                fontSize: 14, color: AppColors.text),
            decoration: InputDecoration(
              hintText:       widget.hint,
              hintStyle:      GoogleFonts.spaceGrotesk(
                  fontSize: 14, color: AppColors.gray.withValues(alpha: 0.6)),
              filled:         true,
              fillColor:      AppColors.bg,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: AppRadius.controlR,
                borderSide:   BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppRadius.controlR,
                borderSide:   BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadius.controlR,
                borderSide:   BorderSide(
                    color: AppColors.accentGlow, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: AppRadius.controlR,
                borderSide:   BorderSide(
                    color: AppColors.error),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: AppRadius.controlR,
                borderSide:   BorderSide(
                    color: AppColors.error, width: 1.5),
              ),
              errorStyle: GoogleFonts.spaceGrotesk(
                  fontSize: 10, color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Buttons ───────────────────────────────────────────────────────────────────

class _FilledButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _FilledButton({required this.label, required this.onTap});

  @override
  State<_FilledButton> createState() => _FilledButtonState();
}

class _FilledButtonState extends State<_FilledButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.accentGlow.withValues(alpha: _hovered ? 0.88 : 1),
            borderRadius: AppRadius.controlR,
          ),
          child: Center(
            child: Text(
              widget.label,
              style: GoogleFonts.spaceGrotesk(
                  fontSize:      14,
                  fontWeight:    FontWeight.w600,
                  color:         AppColors.onAccentGlow),
            ),
          ),
        ),
      ),
    );
  }
}

class _OutlineButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _OutlineButton({required this.label, required this.onTap});

  @override
  State<_OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<_OutlineButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(
              horizontal: 28, vertical: 14),
          decoration: BoxDecoration(
            color:  _hovered ? AppColors.surface : Colors.transparent,
            border: Border.all(color: AppColors.border),
            borderRadius: AppRadius.controlR,
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.spaceGrotesk(
                fontSize:      14,
                fontWeight:    FontWeight.w600,
                color:         AppColors.text),
          ),
        ),
      ),
    );
  }
}