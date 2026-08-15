import 'package:flutter/material.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final body = GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: AppContent.galleryAssets.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final asset = AppContent.galleryAssets[index];
        return GestureDetector(
          onTap: () => _openFull(context, asset),
          child: Hero(
            tag: asset,
            child: Material(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              child: Ink(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppShadows.soft,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    asset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: AppColors.surfaceMuted,
                      child: const Icon(Icons.image_not_supported_outlined),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    if (!showBack) return body;

    return AppScaffold(
      title: context.t('nav_gallery'),
      body: body,
    );
  }

  void _openFull(BuildContext context, String asset) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        pageBuilder: (_, _, _) => Scaffold(
          backgroundColor: Colors.black.withValues(alpha: 0.92),
          body: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Center(
              child: Hero(
                tag: asset,
                child: InteractiveViewer(
                  child: Image.asset(asset, fit: BoxFit.contain),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
