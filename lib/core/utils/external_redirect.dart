import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_lang.dart';
import '../theme/app_colors.dart';
import '../widgets/common_widgets.dart';

/// Confirms with the user, then opens an external URL in the system browser.
/// Never embeds a WebView.
Future<void> confirmAndOpenUrl(
  BuildContext context, {
  required String url,
  String? title,
}) async {
  final proceed = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(title == null ? context.t('leave_app') : context.t('open_title', {'title': title})),
        content: Text(
          context.t('redirect_body', {'org': context.t('org_name')}),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.t('cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              minimumSize: const Size(96, 44),
            ),
            child: Text(context.t('continue')),
          ),
        ],
      );
    },
  );

  if (proceed != true || !context.mounted) return;

  final uri = Uri.tryParse(url);
  if (uri == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.t('link_invalid'))),
    );
    return;
  }

  final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.t('link_failed'))),
    );
  }
}

class ExternalLinkTile extends StatelessWidget {
  const ExternalLinkTile({
    super.key,
    required this.title,
    required this.url,
    this.description = '',
    this.color = AppColors.primary,
    this.icon,
  });

  final String title;
  final String url;
  final String description;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => confirmAndOpenUrl(context, url: url, title: title),
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AppColors.wash(color),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon ?? Icons.link_rounded, color: AppColors.adapt(color), size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (description.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.iconMuted,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: AppColors.textSecondary.withValues(alpha: 0.55),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
