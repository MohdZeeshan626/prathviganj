import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class MoreHubScreen extends StatefulWidget {
  const MoreHubScreen({super.key});

  @override
  State<MoreHubScreen> createState() => _MoreHubScreenState();
}

class _MoreHubScreenState extends State<MoreHubScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  final _email = TextEditingController();
  final _mohalla = TextEditingController();
  final _details = TextEditingController();
  String? _ward;
  String? _subject;
  bool _submitted = false;

  @override
  void dispose() {
    _name.dispose();
    _mobile.dispose();
    _email.dispose();
    _mohalla.dispose();
    _details.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitted = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.t('complaint_submitted'))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        _SectionTitle(icon: Icons.edit_note_rounded, title: context.t('submit_grievance')),
        _GrievanceCard(
          formKey: _formKey,
          name: _name,
          mobile: _mobile,
          email: _email,
          mohalla: _mohalla,
          details: _details,
          ward: _ward,
          subject: _subject,
          submitted: _submitted,
          onWard: (v) => setState(() => _ward = v),
          onSubject: (v) => setState(() => _subject = v),
          onSubmit: _submit,
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.ink),
          const SizedBox(width: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}

class _GrievanceCard extends StatelessWidget {
  const _GrievanceCard({
    required this.formKey,
    required this.name,
    required this.mobile,
    required this.email,
    required this.mohalla,
    required this.details,
    required this.ward,
    required this.subject,
    required this.submitted,
    required this.onWard,
    required this.onSubject,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController name;
  final TextEditingController mobile;
  final TextEditingController email;
  final TextEditingController mohalla;
  final TextEditingController details;
  final String? ward;
  final String? subject;
  final bool submitted;
  final ValueChanged<String?> onWard;
  final ValueChanged<String?> onSubject;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            if (submitted) ...[
              SuccessBanner(message: context.t('complaint_recorded')),
              const SizedBox(height: 14),
            ],
            _FieldLabel(text: context.t('full_name'), required: true),
            TextFormField(
              controller: name,
              decoration: _input(context.t('enter_name')),
              textCapitalization: TextCapitalization.words,
              validator: (v) => (v == null || v.trim().isEmpty) ? context.t('name_required') : null,
            ),
            const SizedBox(height: 12),
            _FieldLabel(text: context.t('mobile_number'), required: true),
            TextFormField(
              controller: mobile,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              decoration: _input(context.t('mobile_hint')),
              validator: (v) => (v == null || v.length != 10) ? context.t('mobile_invalid') : null,
            ),
            const SizedBox(height: 12),
            _FieldLabel(text: context.t('email'), required: true),
            TextFormField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: _input(context.t('email_hint')),
              validator: (v) => (v == null || !v.contains('@')) ? context.t('email_invalid') : null,
            ),
            const SizedBox(height: 12),
            _FieldLabel(text: context.t('ward_no'), required: true),
            DropdownButtonFormField<String>(
              // ignore: deprecated_member_use
              value: ward,
              isExpanded: true,
              decoration: _input(context.t('select_ward')),
              items: [
                for (final w in AppContent.wards)
                  DropdownMenuItem(value: '${w.number}', child: Text(context.l10n.wardOption(w.number))),
              ],
              onChanged: onWard,
              validator: (v) => v == null ? context.t('ward_required') : null,
            ),
            const SizedBox(height: 12),
            _FieldLabel(text: context.t('mohalla'), required: true),
            TextFormField(
              controller: mohalla,
              decoration: _input(context.t('enter_mohalla')),
              validator: (v) => (v == null || v.trim().isEmpty) ? context.t('mohalla_required') : null,
            ),
            const SizedBox(height: 12),
            _FieldLabel(text: context.t('subject'), required: true),
            DropdownButtonFormField<String>(
              // ignore: deprecated_member_use
              value: subject,
              isExpanded: true,
              decoration: _input(context.t('select_subject')),
              items: [
                for (final s in AppContent.grievanceSubjects)
                  DropdownMenuItem(value: s, child: Text(context.l10n.subject(s))),
              ],
              onChanged: onSubject,
              validator: (v) => v == null ? context.t('subject_required') : null,
            ),
            const SizedBox(height: 12),
            _FieldLabel(text: context.t('description')),
            TextFormField(
              controller: details,
              minLines: 3,
              maxLines: 5,
              decoration: _input(context.t('describe_issue')),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onSubmit,
                icon: const Icon(Icons.play_arrow_rounded, size: 20),
                label: Text(context.t('submit')),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.civicNavy,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
    );
  }

  static InputDecoration _input(String hint) {
    return InputDecoration(hintText: hint);
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text, this.required = false});

  final String text;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          text: text,
          style: Theme.of(context).textTheme.titleSmall,
          children: [
            if (required)
              TextSpan(
                text: ' *',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.adapt(AppColors.primary),
                    ),
              ),
          ],
        ),
      ),
    );
  }
}

