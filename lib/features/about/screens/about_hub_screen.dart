import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';
import '../../../data/models.dart';

class AboutHubScreen extends StatelessWidget {
  const AboutHubScreen({super.key});

  static const _routes = {
    'about_np': AppRoutes.aboutNp,
    'ward_info': AppRoutes.wardInfo,
    'ward_member': AppRoutes.wardMember,
    'google_map': AppRoutes.locationMap,
  };

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('about_us'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text(
            context.t('about_prithviganj'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 14),
          AboutQuickGrid(
            items: AppContent.aboutMenu,
            onOpen: (id) => Navigator.pushNamed(context, _routes[id]!),
          ),
        ],
      ),
    );
  }
}

class AboutQuickGrid extends StatelessWidget {
  const AboutQuickGrid({
    super.key,
    required this.items,
    required this.onOpen,
  });

  final List<MenuItem> items;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = [
      AppColors.civicNavy,
      AppColors.linkBlue,
      AppColors.navy,
      AppColors.primary,
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.55,
      children: [
        for (var i = 0; i < items.length; i++)
          ServiceShortcutTile(
            label: context.l10n.label(items[i].id),
            icon: items[i].icon,
            color: colors[i % colors.length],
            onTap: () => onOpen(items[i].id),
          ),
      ],
    );
  }
}

class AboutNpScreen extends StatelessWidget {
  const AboutNpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('about_np'),
      body: ContentDetailView(
        title: context.t('org_name'),
        paragraphs: [
          context.t('about_p1'),
          context.t('about_p2'),
          context.t('about_p3'),
        ],
        footer: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceMuted,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.t('quick_facts'), style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 10),
              _StatRow(label: context.t('fact_wards'), value: '${AppContent.wards.length}'),
              _StatRow(label: context.t('fact_houses'), value: '${AppContent.totalHouses}'),
              _StatRow(label: context.t('fact_formed'), value: '2021-22'),
              _StatRow(label: context.t('fact_district'), value: context.t('district_short')),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyLarge)),
          Text(value, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.adapt(AppColors.primary))),
        ],
      ),
    );
  }
}
