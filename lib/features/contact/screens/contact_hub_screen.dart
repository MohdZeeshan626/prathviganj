import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/external_redirect.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class ContactHubScreen extends StatelessWidget {
  const ContactHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('contact_us'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          MenuTile(
            title: context.t('contact_details'),
            subtitle: context.t('contact_details_sub'),
            icon: Icons.contact_mail_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.contactDetails),
          ),
          const SizedBox(height: 10),
          MenuTile(
            title: context.t('grievance'),
            subtitle: context.t('grievance_sub'),
            icon: Icons.report_problem_outlined,
            color: AppColors.linkPink,
            onTap: () => Navigator.pushNamed(context, AppRoutes.grievance),
          ),
        ],
      ),
    );
  }
}

class ContactDetailsScreen extends StatelessWidget {
  const ContactDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('contact_details'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          _infoCard(
            context,
            icon: Icons.location_on_outlined,
            title: context.t('office_address'),
            value: context.t('address_value'),
            onTap: () => confirmAndOpenUrl(
              context,
              url:
                  'https://www.google.com/maps/search/?api=1&query=${AppContent.mapInfo.latitude},${AppContent.mapInfo.longitude}',
              title: context.t('google_maps'),
            ),
          ),
          _infoCard(
            context,
            icon: Icons.email_outlined,
            title: context.t('email'),
            value: '${AppContent.emailPrimary}\n${AppContent.emailSecondary}\n${AppContent.emailNic}',
            onTap: () => confirmAndOpenUrl(
              context,
              url: 'mailto:${AppContent.emailPrimary}',
              title: context.t('email'),
            ),
          ),
          _infoCard(
            context,
            icon: Icons.phone_outlined,
            title: context.t('phone'),
            value: '${context.t('phone_na')}\n${AppContent.phoneDisplay}',
          ),
          _infoCard(
            context,
            icon: Icons.share_outlined,
            title: context.t('social_media'),
            value:
                'Facebook: ${context.t('org_name')}\nTwitter: ${AppContent.socialTwitter}\nInstagram: ${AppContent.socialInstagram}\nYouTube: ${AppContent.socialYoutube}',
          ),
        ],
      ),
    );
  }

  Widget _infoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.wash(AppColors.primary),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: AppColors.adapt(AppColors.primary)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(value, style: Theme.of(context).textTheme.bodyLarge),
                    ],
                  ),
                ),
                if (onTap != null)
                  Icon(Icons.open_in_new_rounded, size: 16, color: AppColors.textSecondary.withValues(alpha: 0.7)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GrievanceScreen extends StatefulWidget {
  const GrievanceScreen({super.key});

  @override
  State<GrievanceScreen> createState() => _GrievanceScreenState();
}

class _GrievanceScreenState extends State<GrievanceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  final _email = TextEditingController();
  final _mohalla = TextEditingController();
  String? _ward;
  String? _subject;
  bool _submitted = false;

  static const _subjects = AppContent.grievanceSubjects;

  @override
  void dispose() {
    _name.dispose();
    _mobile.dispose();
    _email.dispose();
    _mohalla.dispose();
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
    return AppScaffold(
      title: context.t('grievance'),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            if (_submitted) ...[
              SuccessBanner(
                message: context.t('complaint_recorded'),
              ),
              const SizedBox(height: 16),
            ],
            FormCard(
              title: context.t('complaint_details'),
              icon: Icons.report_problem_outlined,
              color: AppColors.linkPink,
              children: [
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: context.t('name_star'),
                    prefixIcon: const Icon(Icons.person_outline_rounded, size: 20),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (v) => (v == null || v.trim().isEmpty) ? context.t('name_required') : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _mobile,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  decoration: InputDecoration(
                    labelText: context.t('mobile_star'),
                    prefixIcon: const Icon(Icons.phone_outlined, size: 20),
                  ),
                  validator: (v) => (v == null || v.length != 10) ? context.t('mobile_invalid') : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: context.t('email_star'),
                    prefixIcon: const Icon(Icons.email_outlined, size: 20),
                  ),
                  validator: (v) => (v == null || !v.contains('@')) ? context.t('email_invalid') : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  // ignore: deprecated_member_use
                  value: _ward,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: context.t('ward_star'),
                    prefixIcon: const Icon(Icons.map_outlined, size: 20),
                  ),
                  items: [
                    for (final w in AppContent.wards)
                      DropdownMenuItem(value: '${w.number}', child: Text(context.l10n.wardOption(w.number))),
                  ],
                  onChanged: (v) => setState(() => _ward = v),
                  validator: (v) => v == null ? context.t('ward_required') : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _mohalla,
                  decoration: InputDecoration(
                    labelText: context.t('mohalla_star'),
                    prefixIcon: const Icon(Icons.location_on_outlined, size: 20),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? context.t('mohalla_required') : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  // ignore: deprecated_member_use
                  value: _subject,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: context.t('subject_star'),
                    prefixIcon: const Icon(Icons.list_alt_outlined, size: 20),
                  ),
                  items: [
                    for (final s in _subjects)
                      DropdownMenuItem(value: s, child: Text(context.l10n.subject(s))),
                  ],
                  onChanged: (v) => setState(() => _subject = v),
                  validator: (v) => v == null ? context.t('subject_required') : null,
                ),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.send_rounded),
              label: Text(context.t('submit_complaint')),
            ),
          ],
        ),
      ),
    );
  }
}
