import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class WardInfoScreen extends StatelessWidget {
  const WardInfoScreen({super.key});

  static Color get _border => AppColors.border;
  static Color get _headerBg => AppColors.tableHeader;

  @override
  Widget build(BuildContext context) {
    final wards = AppContent.wards;

    return AppScaffold(
      title: context.t('ward_information'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _border),
            ),
            clipBehavior: Clip.antiAlias,
            child: Table(
              columnWidths: const {
                0: FlexColumnWidth(2.4),
                1: FlexColumnWidth(1.2),
                2: FlexColumnWidth(0.9),
              },
              border: TableBorder(
                horizontalInside: BorderSide(color: _border),
                verticalInside: BorderSide(color: _border),
              ),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                TableRow(
                  decoration: BoxDecoration(color: _headerBg),
                  children: [
                    _headerCell(context, context.t('ward_name'), align: TextAlign.left),
                    _headerCell(context, context.t('ward_number')),
                    _headerCell(context, context.t('houses')),
                  ],
                ),
                for (final ward in wards)
                  TableRow(
                    decoration: BoxDecoration(color: AppColors.surface),
                    children: [
                      _bodyCell(context, context.l10n.wardName(ward.number), align: TextAlign.left, bold: true),
                      _bodyCell(context, '${ward.number}'),
                      _bodyCell(context, '${ward.houses}'),
                    ],
                  ),
                TableRow(
                  decoration: BoxDecoration(color: _headerBg),
                  children: [
                    _bodyCell(context, context.t('total'), align: TextAlign.left, bold: true),
                    _bodyCell(context, '${wards.length}', bold: true),
                    _bodyCell(context, '${AppContent.totalHouses}', bold: true),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerCell(BuildContext context, String label, {TextAlign align = TextAlign.center}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Text(
        label,
        textAlign: align,
        style: Theme.of(context).textTheme.labelLarge,
      ),
    );
  }

  Widget _bodyCell(
    BuildContext context,
    String value, {
    TextAlign align = TextAlign.center,
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Text(
        value,
        textAlign: align,
        style: bold
            ? Theme.of(context).textTheme.titleSmall
            : Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
      ),
    );
  }
}

class WardMapScreen extends StatelessWidget {
  const WardMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('ward_map'),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: AppContent.wards.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.15,
        ),
        itemBuilder: (context, index) {
          final ward = AppContent.wards[index];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary.withValues(alpha: 0.9),
                  AppColors.primaryDark,
                ],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.t('ward_label', {'n': '${ward.number}'}),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white70),
                ),
                const Spacer(),
                Text(
                  context.l10n.wardName(ward.number),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  context.t('houses_n', {'n': '${ward.houses}'}),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
