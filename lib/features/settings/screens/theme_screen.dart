import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_controller.dart';
import '../../../core/widgets/common_widgets.dart';

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.themeController.mode;
    final t = context.t;

    return AppScaffold(
      title: t('theme_title'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text(
            t('theme_subtitle'),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '${t('theme_current')}: ${_label(t, mode)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 22),
          _ThemeCard(
            selected: mode == ThemeMode.light,
            icon: Icons.light_mode_outlined,
            title: t('theme_light'),
            hint: t('theme_light_hint'),
            onTap: () => _select(context, ThemeMode.light),
          ),
          const SizedBox(height: 12),
          _ThemeCard(
            selected: mode == ThemeMode.dark,
            icon: Icons.dark_mode_outlined,
            title: t('theme_dark'),
            hint: t('theme_dark_hint'),
            onTap: () => _select(context, ThemeMode.dark),
          ),
          const SizedBox(height: 12),
          _ThemeCard(
            selected: mode == ThemeMode.system,
            icon: Icons.phone_iphone_rounded,
            title: t('theme_system'),
            hint: t('theme_system_hint'),
            onTap: () => _select(context, ThemeMode.system),
          ),
        ],
      ),
    );
  }

  String _label(String Function(String) t, ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => t('theme_light'),
      ThemeMode.dark => t('theme_dark'),
      ThemeMode.system => t('theme_system'),
    };
  }

  Future<void> _select(BuildContext context, ThemeMode value) async {
    await context.themeController.setMode(value);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.t('theme_saved'))),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.selected,
    required this.icon,
    required this.title,
    required this.hint,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String hint;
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
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? Colors.white.withValues(alpha: 0.14) : AppColors.iconWashNeutral,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: selected ? Colors.white : AppColors.icon,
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
