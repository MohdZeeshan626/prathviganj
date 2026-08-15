import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class DepartmentsHubScreen extends StatelessWidget {
  const DepartmentsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('menu_departments'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          for (var i = 0; i < AppContent.departmentMenu.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: MenuTile(
                title: context.t(AppContent.departmentMenu[i].id),
                subtitle: context.t('tap_to_open'),
                icon: AppContent.departmentMenu[i].icon,
                color: AppColors.accents[i % AppColors.accents.length],
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.departmentDetail,
                  arguments: AppContent.departmentMenu[i].id,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class DepartmentDetailScreen extends StatelessWidget {
  const DepartmentDetailScreen({super.key, required this.departmentId});

  final String departmentId;

  static const _letters = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L'];

  @override
  Widget build(BuildContext context) {
    final page = AppContent.departments[departmentId];
    if (page == null) {
      return AppScaffold(
        title: context.t('menu_departments'),
        body: Center(child: Text(context.t('dept_not_available'))),
      );
    }

    return AppScaffold(
      title: context.t(departmentId),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          if (page.intro.isNotEmpty) ...[
            _IntroCard(paragraphs: [for (final p in page.intro) context.t(p)]),
            const SizedBox(height: 16),
          ],
          for (var i = 0; i < page.sections.length; i++) ...[
            if (i > 0) const SizedBox(height: 16),
            _WorkTable(
              heading: context.l10n.heading(page.sections[i].heading),
              items: [for (final item in page.sections[i].items) context.t(item)],
              letters: _letters,
            ),
          ],
        ],
      ),
    );
  }
}

class _IntroCard extends StatelessWidget {
  const _IntroCard({required this.paragraphs});

  final List<String> paragraphs;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < paragraphs.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            Text(paragraphs[i], style: Theme.of(context).textTheme.bodyLarge),
          ],
        ],
      ),
    );
  }
}

class _WorkTable extends StatelessWidget {
  const _WorkTable({
    required this.heading,
    required this.items,
    required this.letters,
  });

  final String heading;
  final List<String> items;
  final List<String> letters;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: AppShadows.soft,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            color: AppColors.civicNavy,
            child: Text(
              heading,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.onNavy,
                  ),
            ),
          ),
          Table(
            columnWidths: const {
              0: FixedColumnWidth(52),
              1: FlexColumnWidth(),
            },
            border: TableBorder(
              horizontalInside: BorderSide(color: AppColors.border),
              verticalInside: BorderSide(color: AppColors.border),
            ),
            defaultVerticalAlignment: TableCellVerticalAlignment.top,
            children: [
              TableRow(
                decoration: BoxDecoration(color: AppColors.tableHeader),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                    child: Text(
                      context.t('sn'),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Text(
                      context.t('work'),
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
              for (var i = 0; i < items.length; i++)
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                      child: Text(
                        i < letters.length ? letters[i] : '${i + 1}',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: AppColors.ink,
                            ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                      child: Text(
                        items[i],
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
