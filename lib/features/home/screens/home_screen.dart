import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/external_redirect.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';
import '../../../data/models.dart';
import '../../services/screens/services_hub_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _bannerController;
  Timer? _bannerTimer;
  int _bannerIndex = 0;

  @override
  void initState() {
    super.initState();
    _bannerController = PageController();
    _startBanner();
  }

  void _startBanner() {
    _bannerTimer?.cancel();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || AppContent.bannerAssets.isEmpty) return;
      final next = (_bannerIndex + 1) % AppContent.bannerAssets.length;
      _bannerController.animateToPage(
        next,
        duration: const Duration(milliseconds: 480),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  void _open(String route, {Object? args}) {
    Navigator.of(context).pushNamed(route, arguments: args);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: _BannerCarousel(
              controller: _bannerController,
              index: _bannerIndex,
              onChanged: (i) => setState(() => _bannerIndex = i),
            ).animate().fadeIn(duration: 350.ms),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
            child: SectionLabel(
              title: context.t('section_citizen_services'),
              action: context.t('action_more'),
              onAction: () => _open(AppRoutes.servicesHub),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.18,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = AppContent.homeQuickServices[index];
                return ServiceShortcutTile(
                  label: context.l10n.label(item.id),
                  icon: item.icon,
                  color: item.color,
                  onTap: () => openCitizenService(context, item.id),
                ).animate(delay: (18 * index).ms).fadeIn(duration: 220.ms);
              },
              childCount: AppContent.homeQuickServices.length,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
            child: SectionLabel(title: context.t('section_important_links')),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.18,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = _linkGroups[index];
                return DashboardTile(
                  label: context.t(item.$1),
                  icon: item.$3,
                  color: item.$4,
                  onTap: () => _open(item.$5),
                );
              },
              childCount: _linkGroups.length,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 0),
            child: SectionLabel(title: context.t('section_administration')),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => _LeaderCard(
                person: AppContent.leadership[index],
                designation: context.l10n.leaderTitle(index),
              ),
              childCount: AppContent.leadership.length,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
            child: SectionLabel(title: context.t('section_important_sites')),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: AppContent.importantSites.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final site = AppContent.importantSites[index];
                return ActionChip(
                  backgroundColor: AppColors.surface,
                  side: BorderSide(color: AppColors.divider),
                  label: Text(
                    context.t(site.title),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  onPressed: () => confirmAndOpenUrl(
                    context,
                    url: site.url!,
                    title: context.t(site.title),
                  ),
                );
              },
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  static const _linkGroups = <(String, String, IconData, Color, String)>[
    ('section_important_links', 'E-Nagar Seva, AMRUT, SBM', Icons.link_rounded, AppColors.gold, AppRoutes.importantLinks),
    ('civil_services', 'Certificates, RTI, tracking', Icons.verified_user_outlined, AppColors.linkGreen, AppRoutes.citizenServices),
    ('directorate', 'Orders and circulars', Icons.campaign_outlined, AppColors.linkBlue, AppRoutes.directorate),
  ];
}

class _BannerCarousel extends StatelessWidget {
  const _BannerCarousel({
    required this.controller,
    required this.index,
    required this.onChanged,
  });

  final PageController controller;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.soft,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 2.35,
          child: Stack(
            fit: StackFit.expand,
            children: [
              PageView.builder(
                controller: controller,
                onPageChanged: onChanged,
                itemCount: AppContent.bannerAssets.length,
                itemBuilder: (context, i) {
                  return Image.asset(
                    AppContent.bannerAssets[i],
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: AppColors.primaryDark,
                      alignment: Alignment.center,
                      child: const Icon(Icons.image_outlined, color: Colors.white70, size: 40),
                    ),
                  );
                },
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 8,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < AppContent.bannerAssets.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 240),
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        height: 6,
                        width: i == index ? 16 : 6,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: i == index ? 1 : 0.5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LeaderCard extends StatelessWidget {
  const _LeaderCard({required this.person, required this.designation});

  final LeadershipPerson person;
  final String designation;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.soft,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            child: Image.asset(
              person.imageAsset,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: AppColors.surfaceMuted,
                alignment: Alignment.center,
                child: Icon(Icons.person_rounded, size: 42, color: AppColors.adapt(AppColors.primary)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
            child: Column(
              children: [
                Text(
                  context.t(person.name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  designation,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
