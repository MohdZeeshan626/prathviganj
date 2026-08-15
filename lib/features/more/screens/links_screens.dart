import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/external_redirect.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';
import '../../../data/models.dart';

class ImportantLinksScreen extends StatelessWidget {
  const ImportantLinksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ExternalLinkListScreen(
      title: context.t('section_important_links'),
      intro: context.t('links_intro_important'),
      items: AppContent.importantLinks,
    );
  }
}

class CitizenServicesScreen extends StatelessWidget {
  const CitizenServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ExternalLinkListScreen(
      title: context.t('civil_services'),
      intro: context.t('links_intro_citizen'),
      items: AppContent.citizenServices,
    );
  }
}

class DirectorateNoticesScreen extends StatelessWidget {
  const DirectorateNoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ExternalLinkListScreen(
      title: context.t('directorate'),
      intro: context.t('links_intro_directorate'),
      items: AppContent.directorateNotices,
    );
  }
}

class ExternalLinksScreen extends StatelessWidget {
  const ExternalLinksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ExternalLinkListScreen(
      title: context.t('menu_external_links'),
      intro: context.t('links_intro_external'),
      items: AppContent.externalLinks,
    );
  }
}

class InformationHubScreen extends StatelessWidget {
  const InformationHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('information'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          MenuTile(
            title: context.t('helpline'),
            subtitle: context.t('info_helpline_sub'),
            icon: Icons.support_agent_rounded,
            onTap: () => Navigator.pushNamed(context, AppRoutes.infoDetail, arguments: 'helpline'),
          ),
          const SizedBox(height: 10),
          MenuTile(
            title: context.t('rescue_relief'),
            subtitle: context.t('info_rescue_sub'),
            icon: Icons.volunteer_activism_outlined,
            color: AppColors.warning,
            onTap: () => Navigator.pushNamed(context, AppRoutes.infoDetail, arguments: 'rescue'),
          ),
          const SizedBox(height: 10),
          MenuTile(
            title: context.t('property_detail'),
            subtitle: context.t('info_property_sub'),
            icon: Icons.home_work_outlined,
            color: AppColors.gold,
            onTap: () => Navigator.pushNamed(context, AppRoutes.houseId),
          ),
          const SizedBox(height: 10),
          MenuTile(
            title: context.t('check_application'),
            subtitle: context.t('info_status_sub'),
            icon: Icons.track_changes_rounded,
            color: AppColors.linkBlue,
            onTap: () => Navigator.pushNamed(context, AppRoutes.infoDetail, arguments: 'application_status'),
          ),
          const SizedBox(height: 10),
          MenuTile(
            title: context.t('office_appointment'),
            subtitle: context.t('info_appt_sub'),
            icon: Icons.event_available_outlined,
            color: AppColors.linkGreen,
            onTap: () => Navigator.pushNamed(context, AppRoutes.infoDetail, arguments: 'appointment'),
          ),
          const SizedBox(height: 10),
          MenuTile(
            title: context.t('right_to_service'),
            subtitle: context.t('info_rts_sub'),
            icon: Icons.verified_user_outlined,
            color: AppColors.navy,
            onTap: () => Navigator.pushNamed(context, AppRoutes.infoDetail, arguments: 'right_to_service'),
          ),
        ],
      ),
    );
  }
}

class InfoDetailScreen extends StatelessWidget {
  const InfoDetailScreen({super.key, required this.pageId});

  final String pageId;

  @override
  Widget build(BuildContext context) {
    final content = _localizedInfo(context, pageId);
    if (content == null) {
      return AppScaffold(
        title: context.t('information'),
        body: Center(child: Text(context.t('info_not_available'))),
      );
    }

    Widget? footer;
    if (pageId == 'rescue') {
      footer = Padding(
        padding: const EdgeInsets.only(top: 8),
        child: ExternalLinkTile(
          title: context.t('open_rahat'),
          description: context.t('info_rescue_b3'),
          url: 'http://rahat.up.nic.in/',
          color: AppColors.warning,
          icon: Icons.volunteer_activism_outlined,
        ),
      );
    } else if (pageId == 'right_to_service') {
      footer = Padding(
        padding: const EdgeInsets.only(top: 8),
        child: FilledButton(
          onPressed: () => Navigator.pushNamed(context, AppRoutes.citizenCharter),
          child: Text(context.t('open_citizen_charter')),
        ),
      );
    }

    return AppScaffold(
      title: content.title,
      body: ContentDetailView(
        title: content.title,
        paragraphs: content.paragraphs,
        bullets: content.bullets,
        footer: footer,
      ),
    );
  }
}

ContentSection? _localizedInfo(BuildContext context, String id) {
  switch (id) {
    case 'helpline':
      return ContentSection(
        title: context.t('helpline'),
        paragraphs: [context.t('info_helpline_p')],
        bullets: [context.t('info_helpline_b1'), context.t('info_helpline_b2'), context.t('info_helpline_b3')],
      );
    case 'rescue':
      return ContentSection(
        title: context.t('rescue_relief'),
        paragraphs: [context.t('info_rescue_p')],
        bullets: [context.t('info_rescue_b1'), context.t('info_rescue_b2'), context.t('info_rescue_b3')],
      );
    case 'application_status':
      return ContentSection(
        title: context.t('check_application'),
        paragraphs: [context.t('info_status_p1'), context.t('info_status_p2')],
      );
    case 'appointment':
      return ContentSection(
        title: context.t('office_appointment'),
        paragraphs: [context.t('info_appt_p')],
        bullets: [context.t('info_appt_b1'), context.t('info_appt_b2'), context.t('info_appt_b3')],
      );
    case 'right_to_service':
      return ContentSection(
        title: context.t('right_to_service'),
        paragraphs: [context.t('info_rts_p1'), context.t('info_rts_p2')],
      );
    default:
      return AppContent.informationPages[id];
  }
}

class _ExternalLinkListScreen extends StatelessWidget {
  const _ExternalLinkListScreen({
    required this.title,
    required this.items,
    this.intro,
  });

  final String title;
  final String? intro;
  final List<LinkItem> items;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: title,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          if (intro != null) ...[
            Text(
              intro!,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
          ],
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ExternalLinkTile(
                title: context.t(item.title),
                description: context.t(item.description),
                url: item.url ?? '',
                color: item.color,
                icon: item.icon,
              ),
            ),
        ],
      ),
    );
  }
}
