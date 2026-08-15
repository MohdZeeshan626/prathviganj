import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/external_redirect.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';
import '../../about/screens/about_hub_screen.dart';

class OfficeInfoScreen extends StatelessWidget {
  const OfficeInfoScreen({super.key});

  static const _aboutRoutes = {
    'about_np': AppRoutes.aboutNp,
    'ward_info': AppRoutes.wardInfo,
    'ward_member': AppRoutes.wardMember,
    'google_map': AppRoutes.locationMap,
  };

  static final _infoItems = <_InfoItem>[
    _InfoItem(
      title: 'Helpline Number',
      icon: Icons.headset_mic_outlined,
      color: AppColors.primary,
      route: AppRoutes.infoDetail,
      args: 'helpline',
    ),
    _InfoItem(
      title: 'Rescue & Relief',
      icon: Icons.medical_services_outlined,
      color: AppColors.gold,
      route: AppRoutes.infoDetail,
      args: 'rescue',
    ),
    _InfoItem(
      title: 'Property Detail',
      icon: Icons.home_work_outlined,
      color: AppColors.civicNavy,
      route: AppRoutes.houseId,
    ),
    _InfoItem(
      title: 'Check Application Status',
      icon: Icons.track_changes_rounded,
      color: AppColors.linkBlue,
      route: AppRoutes.infoDetail,
      args: 'application_status',
    ),
    _InfoItem(
      title: 'Office Appointment',
      icon: Icons.event_available_outlined,
      color: AppColors.linkGreen,
      route: AppRoutes.infoDetail,
      args: 'appointment',
    ),
    _InfoItem(
      title: 'Right to Service',
      icon: Icons.verified_user_outlined,
      color: AppColors.navy,
      route: AppRoutes.infoDetail,
      args: 'right_to_service',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('about'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
        children: [
          _SectionHeading(context.t('about_prithviganj')),
          AboutQuickGrid(
            items: AppContent.aboutMenu,
            onOpen: (id) => Navigator.pushNamed(context, _aboutRoutes[id]!),
          ),
          const SizedBox(height: 28),
          _SectionHeading(context.t('contact_information')),
          const _ContactInformationCard(),
          const SizedBox(height: 28),
          _SectionHeading(context.t('information')),
          for (var i = 0; i < _infoItems.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            _InfoRowCard(
              item: _infoItems[i],
              onTap: () => Navigator.pushNamed(
                context,
                _infoItems[i].route,
                arguments: _infoItems[i].args,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ContactInformationCard extends StatelessWidget {
  const _ContactInformationCard();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppShadows.soft,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(width: 6, color: AppColors.civicNavy),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 16, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ContactRow(
                          icon: Icons.apartment_outlined,
                          label: context.t('office_address'),
                          value: context.t('address_value'),
                          onTap: () => confirmAndOpenUrl(
                            context,
                            url:
                                'https://www.google.com/maps/search/?api=1&query=${AppContent.mapInfo.latitude},${AppContent.mapInfo.longitude}',
                            title: context.t('google_maps'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _ContactRow(
                          icon: Icons.phone_outlined,
                          label: context.t('phone'),
                          value:
                              '${AppContent.phoneDisplay}\n${context.t('phone_na')}',
                          onTap: () => confirmAndOpenUrl(
                            context,
                            url: 'tel:${AppContent.phoneDisplay.replaceAll(' ', '')}',
                            title: context.t('phone'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _ContactRow(
                          icon: Icons.mail_outline_rounded,
                          label: context.t('email'),
                          value:
                              '${AppContent.emailPrimary}\n${AppContent.emailSecondary}\n${AppContent.emailNic}',
                          onTap: () => confirmAndOpenUrl(
                            context,
                            url: 'mailto:${AppContent.emailPrimary}',
                            title: context.t('email'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _ContactRow(
                          icon: Icons.share_outlined,
                          label: context.t('social'),
          value:
              'Facebook: ${context.t('org_name')}\nTwitter: ${AppContent.socialTwitter}\nInstagram: ${AppContent.socialInstagram}\nYouTube: ${AppContent.socialYoutube}',
                        ),
                        const SizedBox(height: 12),
                        Divider(height: 1, color: AppColors.border),
                        const SizedBox(height: 10),
                        InkWell(
                          onTap: () => confirmAndOpenUrl(
                            context,
                            url: AppContent.website,
                            title: context.t('website'),
                          ),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: AppColors.tableHeader,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Icon(
                              Icons.language_rounded,
                              size: 18,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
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

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 20, color: AppColors.ink),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.ink,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRowCard extends StatelessWidget {
  const _InfoRowCard({required this.item, required this.onTap});

  final _InfoItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            boxShadow: AppShadows.soft,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Container(width: 5, color: item.color),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.wash(item.color),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(item.icon, color: AppColors.adapt(item.color), size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              switch (item.args) {
                                'helpline' => context.t('helpline_number'),
                                'rescue' => context.t('rescue_relief'),
                                'application_status' => context.t('check_application'),
                                'appointment' => context.t('office_appointment'),
                                'right_to_service' => context.t('right_to_service'),
                                _ => context.t('property_detail'),
                              },
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.ink,
                                  ),
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.textSecondary.withValues(alpha: 0.7),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}

class _InfoItem {
  const _InfoItem({
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
    this.args,
  });

  final String title;
  final IconData icon;
  final Color color;
  final String route;
  final Object? args;
}
