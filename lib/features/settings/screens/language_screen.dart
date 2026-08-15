import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.langController.lang;
    final t = context.t;

    return AppScaffold(
      title: t('lang_title'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text(
            t('lang_subtitle'),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '${t('lang_current')}: ${lang == AppLang.hindi ? t('lang_hindi_native') : t('lang_english_simple')}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 22),
          _LanguageCard(
            selected: lang == AppLang.english,
            badge: 'A',
            title: t('lang_english_simple'),
            hint: t('lang_english_hint'),
            sample: t('lang_english_sample'),
            onTap: () => _select(context, AppLang.english),
          ),
          const SizedBox(height: 12),
          _LanguageCard(
            selected: lang == AppLang.hindi,
            badge: 'अ',
            title: t('lang_hindi_native'),
            hint: t('lang_hindi_hint'),
            sample: t('lang_hindi_sample'),
            onTap: () => _select(context, AppLang.hindi),
          ),
        ],
      ),
    );
  }

  Future<void> _select(BuildContext context, AppLang value) async {
    await context.langController.setLang(value);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.t('lang_saved'))),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.selected,
    required this.badge,
    required this.title,
    required this.hint,
    required this.sample,
    required this.onTap,
  });

  final bool selected;
  final String badge;
  final String title;
  final String hint;
  final String sample;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.civicNavy : AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? AppColors.civicNavy : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
            boxShadow: selected ? null : AppShadows.soft,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? Colors.white.withValues(alpha: 0.14) : AppColors.iconWashNeutral,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  badge,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: selected ? Colors.white : AppColors.ink,
                      ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: selected ? Colors.white : AppColors.textPrimary,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hint,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: selected ? Colors.white.withValues(alpha: 0.85) : AppColors.textSecondary,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      sample,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: selected ? Colors.white.withValues(alpha: 0.9) : AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                color: selected ? AppColors.gold : AppColors.iconMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
