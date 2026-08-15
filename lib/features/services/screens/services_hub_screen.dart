import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/external_redirect.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

Future<void> openCitizenService(BuildContext context, String id) async {
  switch (id) {
    case 'property_tax':
      await Navigator.pushNamed(context, AppRoutes.propertyTax);
    case 'grievance':
      await Navigator.pushNamed(context, AppRoutes.grievance);
    case 'know_house_id':
      await Navigator.pushNamed(context, AppRoutes.houseId);
    case 'citizen_charter':
      await Navigator.pushNamed(context, AppRoutes.citizenCharter);
    case 'jansunwai':
      await confirmAndOpenUrl(context, url: AppContent.jansunwaiUrl, title: context.t('jansunwai'));
    case 'jal_nigam':
      await confirmAndOpenUrl(context, url: AppContent.jalNigamUrl, title: context.t('jal_nigam'));
    case 'birth_death':
      await confirmAndOpenUrl(context, url: AppContent.birthDeathUrl, title: context.t('birth_death'));
    case 'house_mutation':
    case 'trade_license':
    case 'building_permission':
      await Navigator.pushNamed(context, AppRoutes.serviceForm, arguments: id);
    case 'advertising_tax':
    case 'road_construction':
      await Navigator.pushNamed(context, AppRoutes.serviceInfo, arguments: id);
    default:
      await Navigator.pushNamed(context, AppRoutes.serviceInfo, arguments: id);
  }
}

class ServicesHubScreen extends StatelessWidget {
  const ServicesHubScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final items = AppContent.allCitizenServices;
    final body = ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.18,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return ServiceShortcutTile(
              label: context.l10n.label(item.id),
              icon: item.icon,
              color: item.color,
              onTap: () => openCitizenService(context, item.id),
            );
          },
        ),
      ],
    );

    if (!showBack) return body;

    return AppScaffold(
      title: context.t('all_services'),
      body: body,
    );
  }
}

class ServiceInfoScreen extends StatelessWidget {
  const ServiceInfoScreen({super.key, required this.serviceId});

  final String serviceId;

  @override
  Widget build(BuildContext context) {
    final content = AppContent.serviceInfo[serviceId];
    if (content == null) {
      return AppScaffold(
        title: context.t('nav_services'),
        body: Center(child: Text(context.t('service_not_available'))),
      );
    }

    return AppScaffold(
      title: context.t(content.title),
      body: ContentDetailView(
        title: context.t(content.title),
        paragraphs: [for (final p in content.paragraphs) context.t(p)],
        bullets: [for (final b in content.bullets) context.t(b)],
        footer: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.t('office_contact'), style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(context.t('address_value'), style: Theme.of(context).textTheme.bodyLarge),
              Text(AppContent.emailPrimary, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 8),
              Text(
                context.t('svc_portals_note'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
