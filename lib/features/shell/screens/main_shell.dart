import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';
import '../../gallery/screens/gallery_screen.dart';
import '../../home/screens/home_screen.dart';
import '../../more/screens/more_hub_screen.dart';
import '../../notices/screens/notices_hub_screen.dart';
import '../../services/screens/services_hub_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _index = 0;

  void _go(int index) {
    setState(() => _index = index);
  }

  void _open(String route, {Object? args}) {
    Navigator.of(context).pop();
    Navigator.of(context).pushNamed(route, arguments: args);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    AppColors.bind(palette);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: palette.background,
        endDrawer: _AppDrawer(onOpen: _open),
        body: SafeArea(
          child: Column(
            children: [
              const AppHeader(),
              Divider(height: 1, color: AppColors.divider.withValues(alpha: 0.45)),
              Expanded(
                child: IndexedStack(
                  index: _index,
                  children: const [
                    HomeScreen(),
                    ServicesHubScreen(showBack: false),
                    NoticesHubScreen(showBack: false),
                    GalleryScreen(showBack: false),
                    MoreHubScreen(),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _go,
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home_rounded), label: context.t('nav_home')),
            NavigationDestination(icon: const Icon(Icons.grid_view_outlined), selectedIcon: const Icon(Icons.grid_view_rounded), label: context.t('nav_services')),
            NavigationDestination(icon: const Icon(Icons.campaign_outlined), selectedIcon: const Icon(Icons.campaign_rounded), label: context.t('nav_notices')),
            NavigationDestination(icon: const Icon(Icons.photo_library_outlined), selectedIcon: const Icon(Icons.photo_library_rounded), label: context.t('nav_gallery')),
            NavigationDestination(icon: const Icon(Icons.support_agent_outlined), selectedIcon: const Icon(Icons.support_agent_rounded), label: context.t('grievance')),
          ],
        ),
      ),
    );
  }
}

class _AppDrawer extends StatelessWidget {
  const _AppDrawer({required this.onOpen});

  final void Function(String route, {Object? args}) onOpen;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
              child: Row(
                children: [
                  const AppLogo(size: 42),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.t('org_name'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          context.t('district_short'),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _group(
              context,
              context.t('menu_about_contact'),
              [
                _item(context.t('history'), AppRoutes.aboutNp, Icons.description_outlined),
                _item(context.t('ward_info'), AppRoutes.wardInfo, Icons.map_outlined),
                _item(context.t('ward_member'), AppRoutes.wardMember, Icons.groups_outlined),
                _item(context.t('google_map'), AppRoutes.locationMap, Icons.place_outlined),
                _item(context.t('contact'), AppRoutes.contactDetails, Icons.contact_mail_outlined),
              ],
              icon: Icons.info_outline_rounded,
            ),
            _group(
              context,
              context.t('menu_departments'),
              [
                for (final d in AppContent.departmentMenu)
                  _item(context.t(d.id), AppRoutes.departmentDetail, d.icon, args: d.id),
              ],
              icon: Icons.account_balance_outlined,
            ),
            _group(
              context,
              context.t('menu_taxation'),
              [
                _item(context.t('know_house_id'), AppRoutes.houseId, Icons.search_rounded),
                _item(context.t('property_tax'), AppRoutes.propertyTax, Icons.payments_outlined),
              ],
              icon: Icons.payments_outlined,
            ),
            _group(
              context,
              context.t('menu_finance'),
              [
                _item(context.t('budget'), AppRoutes.financeDetail, Icons.account_balance_wallet_outlined, args: 'budget'),
                _item(context.t('audit'), AppRoutes.financeDetail, Icons.balance_outlined, args: 'audit'),
              ],
              icon: Icons.account_balance_wallet_outlined,
            ),
            _link(context.t('menu_citizen_charter'), Icons.menu_book_outlined, AppRoutes.citizenCharter),
            _link(context.t('menu_language'), Icons.translate_rounded, AppRoutes.language),
            _link(context.t('menu_theme'), Icons.contrast_rounded, AppRoutes.theme),
            const Divider(height: 20),
            ListTile(
              leading: const Icon(Icons.open_in_new_rounded),
              title: Text(context.t('menu_external_links')),
              onTap: () => onOpen(AppRoutes.externalLinks),
            ),
          ],
        ),
      ),
    );
  }

  Widget _group(
    BuildContext context,
    String title,
    List<_DrawerItem> items, {
    IconData? icon,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        childrenPadding: const EdgeInsets.only(left: 8),
        leading: icon == null ? null : Icon(icon),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        children: [
          for (final item in items)
            ListTile(
              dense: true,
              leading: Icon(item.icon, size: 20),
              title: Text(item.label),
              onTap: () => onOpen(item.route, args: item.args),
            ),
        ],
      ),
    );
  }

  Widget _link(String label, IconData icon, String route) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () => onOpen(route),
    );
  }

  _DrawerItem _item(String label, String route, IconData icon, {Object? args}) {
    return _DrawerItem(label: label, route: route, icon: icon, args: args);
  }
}

class _DrawerItem {
  const _DrawerItem({
    required this.label,
    required this.route,
    required this.icon,
    this.args,
  });

  final String label;
  final String route;
  final IconData icon;
  final Object? args;
}
