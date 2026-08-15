import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class FinanceHubScreen extends StatelessWidget {
  const FinanceHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('account_finance'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          for (var i = 0; i < AppContent.financeMenu.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: MenuTile(
                title: context.t(AppContent.financeMenu[i].id),
                subtitle: context.t('tap_to_open'),
                icon: AppContent.financeMenu[i].icon,
                color: AppColors.accents[i % AppColors.accents.length],
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.financeDetail,
                  arguments: AppContent.financeMenu[i].id,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class FinanceDetailScreen extends StatelessWidget {
  const FinanceDetailScreen({super.key, required this.financeId});

  final String financeId;

  @override
  Widget build(BuildContext context) {
    final isAudit = financeId == 'audit';
    return AppScaffold(
      title: context.t(isAudit ? 'audit' : 'budget'),
      body: ContentDetailView(
        title: context.t(isAudit ? 'audit' : 'budget'),
        paragraphs: [context.t(isAudit ? 'audit_p' : 'budget_p')],
        footer: EmptyStateCard(
          icon: Icons.folder_open_rounded,
          title: context.t('documents_office'),
          message: context.t('documents_office_msg'),
        ),
      ),
    );
  }
}
