import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../data/app_content.dart';
import '../../../data/models.dart';

class NoticesHubScreen extends StatefulWidget {
  const NoticesHubScreen({super.key, this.showBack = true});

  final bool showBack;

  @override
  State<NoticesHubScreen> createState() => _NoticesHubScreenState();
}

class _NoticesHubScreenState extends State<NoticesHubScreen> {
  static const _pageSize = 6;

  String _filter = 'all';
  int _visible = _pageSize;

  List<NoticeItem> get _all => AppContent.noticeFeed;

  int _count(String id) {
    if (id == 'all') return _all.length;
    return _all.where((item) => _matches(item, id)).length;
  }

  bool _matches(NoticeItem item, String id) {
    return switch (id) {
      'tenders' => item.kind == NoticeKind.tender,
      'press' => item.kind == NoticeKind.press || item.kind == NoticeKind.important,
      'notifications' => item.kind == NoticeKind.notification,
      'forms' => item.kind == NoticeKind.form,
      _ => true,
    };
  }

  List<NoticeItem> get _filtered {
    final items = _filter == 'all' ? [..._all] : _all.where((item) => _matches(item, _filter)).toList();
    items.sort((a, b) {
      final byRank = _pinRank(a).compareTo(_pinRank(b));
      if (byRank != 0) return byRank;
      return b.date.compareTo(a.date);
    });
    return items;
  }

  static int _pinRank(NoticeItem n) {
    if (n.kind == NoticeKind.important) return 0;
    if (n.isNew) return 1;
    return 2;
  }

  void _setFilter(String id) {
    setState(() {
      _filter = id;
      _visible = _pageSize;
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    final featured = _filter == 'all' && items.any((e) => e.kind == NoticeKind.important)
        ? items.firstWhere((e) => e.kind == NoticeKind.important)
        : null;
    final rest = featured == null ? items : items.where((e) => e != featured).toList();
    final shown = rest.take(_visible).toList();
    final hasMore = _visible < rest.length;

    final palette = context.palette;
    final body = ColoredBox(
      color: palette.background,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: _BoardPlaque(count: _all.length),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _FilterBarDelegate(
              child: _FilterRow(
                selected: _filter,
                counts: {
                  'all': _count('all'),
                  'tenders': _count('tenders'),
                  'press': _count('press'),
                  'notifications': _count('notifications'),
                  'forms': _count('forms'),
                },
                onSelect: _setFilter,
              ),
            ),
          ),
          if (shown.isEmpty && featured == null)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              sliver: SliverToBoxAdapter(
                child: EmptyStateCard(
                  icon: Icons.push_pin_outlined,
                  title: context.t('board_empty'),
                  message: context.t('board_empty_msg'),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
              sliver: SliverList.list(
                children: [
                  if (featured != null) ...[
                    NoticeFeedCard(item: featured, featured: true)
                        .animate()
                        .fadeIn(duration: 320.ms)
                        .slideY(begin: 0.05, curve: Curves.easeOutCubic),
                    const SizedBox(height: 14),
                  ],
                  for (var i = 0; i < shown.length; i++) ...[
                    NoticeFeedCard(item: shown[i])
                        .animate(delay: (55 * i).ms)
                        .fadeIn(duration: 280.ms)
                        .slideY(begin: 0.06, curve: Curves.easeOutCubic),
                    const SizedBox(height: 14),
                  ],
                  if (hasMore)
                    Center(
                      child: TextButton.icon(
                        onPressed: () => setState(() => _visible += _pageSize),
                        icon: const Icon(Icons.expand_more_rounded),
                        label: Text(context.t('older_notices')),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.ink,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );

    if (!widget.showBack) return body;

    return AppScaffold(
      title: context.t('notice_board'),
      body: body,
    );
  }
}

class _BoardPlaque extends StatelessWidget {
  const _BoardPlaque({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.civicNavy.withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppNoticeColors.plaqueTop, AppColors.civicNavy, AppNoticeColors.plaqueBottom],
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
                  ),
                  child: const Icon(Icons.push_pin_rounded, color: AppNoticeColors.pinGold, size: AppIconSize.md),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    context.t('notice_board_caps'),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.onNavy,
                          letterSpacing: 1.4,
                        ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppNoticeColors.pinGold,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$count ${context.t('live')}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.civicNavy,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ColoredBox(
              color: AppColors.gold,
              child: SizedBox(height: 3),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBarDelegate extends SliverPersistentHeaderDelegate {
  _FilterBarDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 64;

  @override
  double get maxExtent => 64;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return ColoredBox(
      color: context.palette.background,
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant _FilterBarDelegate oldDelegate) => oldDelegate.child != child;
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.selected,
    required this.counts,
    required this.onSelect,
  });

  final String selected;
  final Map<String, int> counts;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final filters = <(String, String, Color)>[
      ('all', context.t('filter_all'), AppColors.civicNavy),
      ('tenders', context.t('filter_tenders'), AppNoticeColors.tender),
      ('press', context.t('filter_press'), AppNoticeColors.press),
      ('notifications', context.t('filter_alerts'), AppNoticeColors.alert),
      ('forms', context.t('filter_forms'), AppColors.gold),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      scrollDirection: Axis.horizontal,
      children: [
        for (final filter in filters)
          _FilterChip(
            label: filter.$2,
            count: counts[filter.$1] ?? 0,
            color: filter.$3,
            selected: selected == filter.$1,
            onTap: () => onSelect(filter.$1),
          ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: selected ? color : context.palette.surface,
        borderRadius: BorderRadius.circular(22),
        elevation: selected ? 0 : 0,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 7, 8, 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: selected ? color : context.palette.border),
            ),
            child: Row(
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: selected ? AppColors.onPrimary : context.palette.textPrimary,
                      ),
                ),
                const SizedBox(width: 6),
                Container(
                  constraints: const BoxConstraints(minWidth: 20),
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  decoration: BoxDecoration(
                    color: selected ? Colors.white.withValues(alpha: 0.22) : color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$count',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: selected ? AppColors.onPrimary : color,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NoticeListScreen extends StatelessWidget {
  const NoticeListScreen({
    super.key,
    required this.titleKey,
    required this.items,
  });

  final String titleKey;
  final List<NoticeItem> items;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t(titleKey),
      body: ColoredBox(
        color: context.palette.background,
        child: items.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(20),
                child: EmptyStateCard(
                  icon: Icons.push_pin_outlined,
                  title: context.t('board_empty'),
                  message: context.t('board_empty_msg'),
                ),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  for (final item in items) ...[
                    NoticeFeedCard(item: item),
                    const SizedBox(height: 14),
                  ],
                ],
              ),
      ),
    );
  }
}

class DownloadFormsScreen extends StatelessWidget {
  const DownloadFormsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: context.t('download_form'),
      body: ColoredBox(
        color: context.palette.background,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            for (final form in AppContent.downloadForms) ...[
              NoticeFeedCard(
                item: NoticeItem(
                  date: '',
                  title: form.title,
                  kind: NoticeKind.form,
                  snippet: form.description,
                  actionLabel: 'collect_at_office',
                  icon: Icons.description_outlined,
                ),
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }
}

class NoticeFeedCard extends StatelessWidget {
  const NoticeFeedCard({super.key, required this.item, this.featured = false});

  final NoticeItem item;
  final bool featured;

  static const _styles = <NoticeKind, _NoticeStyle>{
    NoticeKind.important: _NoticeStyle(
      accent: AppNoticeColors.important,
      tagBg: AppNoticeColors.importantBg,
      tagFg: AppNoticeColors.importantFg,
      tagKey: 'tag_important',
      icon: Icons.priority_high_rounded,
    ),
    NoticeKind.tender: _NoticeStyle(
      accent: AppNoticeColors.tender,
      tagBg: AppNoticeColors.tenderBg,
      tagFg: AppNoticeColors.tenderFg,
      tagKey: 'tag_tender',
      icon: Icons.gavel_rounded,
    ),
    NoticeKind.press: _NoticeStyle(
      accent: AppNoticeColors.press,
      tagBg: AppNoticeColors.pressBg,
      tagFg: AppColors.warning,
      tagKey: 'tag_press',
      icon: Icons.newspaper_rounded,
    ),
    NoticeKind.form: _NoticeStyle(
      accent: AppColors.gold,
      tagBg: AppNoticeColors.formBg,
      tagFg: AppColors.warning,
      tagKey: 'tag_form',
      icon: Icons.description_outlined,
    ),
    NoticeKind.notification: _NoticeStyle(
      accent: AppNoticeColors.alert,
      tagBg: AppNoticeColors.alertBg,
      tagFg: AppNoticeColors.alertFg,
      tagKey: 'tag_alert',
      icon: Icons.notifications_active_outlined,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final style = _styles[item.kind]!;
    final cardColor = featured ? palette.noticeFeatured : palette.surface;
    final date = context.l10n.formatNoticeDate(item.date);
    final closing = _closingLabel(context, item.closesOn);
    final title = context.t(item.title);
    final snippet = item.snippet == null ? null : context.t(item.snippet!);
    final reference = item.reference == null ? null : context.t(item.reference!);
    final tag = context.t(style.tagKey);

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              onTap: () => _openDetail(context),
              borderRadius: BorderRadius.circular(16),
              child: Ink(
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: featured ? style.accent.withValues(alpha: 0.35) : palette.border,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: palette.shadow,
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(width: 6, color: style.stripe(context)),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    _Stamp(
                                      label: tag,
                                      background: style.chipBg(context),
                                      foreground: style.chipFg(context),
                                      icon: style.icon,
                                    ),
                                    if (item.isNew) ...[
                                      const SizedBox(width: 6),
                                      const _NewSeal(),
                                    ],
                                    const Spacer(),
                                    if (date.isNotEmpty) _DateStamp(date: date),
                                  ],
                                ),
                                if (reference != null) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    reference,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          fontStyle: FontStyle.italic,
                                        ),
                                  ),
                                ],
                                if (closing != null) ...[
                                  const SizedBox(height: 8),
                                  _ClosingChip(label: closing.$1, closed: closing.$2),
                                ],
                                const SizedBox(height: 10),
                                Text(
                                  title,
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                if (snippet != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    snippet,
                                    maxLines: featured ? 3 : 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ],
                                const SizedBox(height: 12),
                                _ActionRow(item: item, style: style, onTap: () => _handleAction(context)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const Positioned(
            top: -8,
            left: 0,
            right: 0,
            child: _PushPin(),
          ),
        ],
      ),
    );
  }

  void _handleAction(BuildContext context) {
    if (item.actionRoute != null) {
      Navigator.pushNamed(context, item.actionRoute!);
      return;
    }
    _openDetail(context);
  }

  void _openDetail(BuildContext context) {
    final style = _styles[item.kind]!;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: context.palette.surface,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Stamp(
                    label: context.t(style.tagKey),
                    background: style.chipBg(context),
                    foreground: style.chipFg(context),
                    icon: style.icon,
                  ),
                  if (item.isNew) ...[
                    const SizedBox(width: 8),
                    const _NewSeal(),
                  ],
                ],
              ),
              const SizedBox(height: 14),
              Text(context.t(item.title), style: Theme.of(context).textTheme.titleLarge),
              if (item.date.isNotEmpty) ...[
                const SizedBox(height: 8),
                _DateStamp(date: context.l10n.formatNoticeDate(item.date)),
              ],
              if (item.reference != null) ...[
                const SizedBox(height: 8),
                Text(context.t(item.reference!), style: Theme.of(context).textTheme.bodyMedium),
              ],
              if (item.snippet != null) ...[
                const SizedBox(height: 14),
                Text(context.t(item.snippet!), style: Theme.of(context).textTheme.bodyLarge),
              ],
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: context.palette.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  context.t('notice_office_note'),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              if (item.actionRoute != null) ...[
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, item.actionRoute!);
                    },
                    style: FilledButton.styleFrom(backgroundColor: AppColors.civicNavy),
                    child: Text(context.t(item.actionLabel ?? 'open')),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  static (String, bool)? _closingLabel(BuildContext context, String? closesOn) {
    if (closesOn == null || closesOn.isEmpty) return null;
    final dt = DateTime.tryParse(closesOn);
    final date = context.l10n.formatNoticeDate(closesOn);
    if (dt == null) return (context.t('closes_on', {'date': date}), false);
    final today = DateTime.now();
    final day = DateTime(dt.year, dt.month, dt.day);
    final now = DateTime(today.year, today.month, today.day);
    if (day.isBefore(now)) return (context.t('closed_on', {'date': date}), true);
    final days = day.difference(now).inDays;
    if (days == 0) return (context.t('closes_today'), false);
    if (days == 1) return (context.t('closes_tomorrow'), false);
    return (context.t('closes_in_days', {'n': '$days'}), false);
  }
}

class _PushPin extends StatelessWidget {
  const _PushPin();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppNoticeColors.pinHighlight, AppNoticeColors.pin, AppNoticeColors.pinShade],
          ),
          border: Border.all(color: AppNoticeColors.pinRing, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppNoticeColors.pin.withValues(alpha: 0.45),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stamp extends StatelessWidget {
  const _Stamp({
    required this.label,
    required this.background,
    required this.foreground,
    required this.icon,
  });

  final String label;
  final Color background;
  final Color foreground;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 10, 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: foreground),
          const SizedBox(width: 4),
          Text(
            label.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: foreground,
                ),
          ),
        ],
      ),
    );
  }
}

class _NewSeal extends StatelessWidget {
  const _NewSeal();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        context.t('tag_new'),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.onPrimary,
            ),
      ),
    );
  }
}

class _DateStamp extends StatelessWidget {
  const _DateStamp({required this.date});

  final String date;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.calendar_today_outlined, size: 11, color: AppColors.textSecondary.withValues(alpha: 0.8)),
        const SizedBox(width: 4),
        Text(
          date,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _ClosingChip extends StatelessWidget {
  const _ClosingChip({required this.label, required this.closed});

  final String label;
  final bool closed;

  @override
  Widget build(BuildContext context) {
    final color = closed ? AppNoticeColors.pin : AppColors.civicNavy;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.22)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
            ),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.item,
    required this.style,
    required this.onTap,
  });

  final NoticeItem item;
  final _NoticeStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = context.t(item.actionLabel ?? 'read_notice');
    final icon = switch (item.kind) {
      NoticeKind.tender => Icons.download_outlined,
      NoticeKind.important => Icons.picture_as_pdf_outlined,
      NoticeKind.press => Icons.menu_book_outlined,
      NoticeKind.form => Icons.inventory_2_outlined,
      NoticeKind.notification => item.actionLabel == 'pay_now'
          ? Icons.payments_outlined
          : Icons.open_in_new_rounded,
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: style.chipBg(context),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: style.chipFg(context)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: style.chipFg(context),
                    ),
              ),
            ),
            Icon(Icons.arrow_forward_rounded, size: 16, color: style.chipFg(context)),
          ],
        ),
      ),
    );
  }
}

class _NoticeStyle {
  const _NoticeStyle({
    required this.accent,
    required this.tagBg,
    required this.tagFg,
    required this.tagKey,
    required this.icon,
  });

  final Color accent;
  final Color tagBg;
  final Color tagFg;
  final String tagKey;
  final IconData icon;

  Color chipBg(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return dark ? tagFg.withValues(alpha: 0.24) : tagBg;
  }

  Color chipFg(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return dark ? AppColors.adapt(tagFg) : tagFg;
  }

  Color stripe(BuildContext context) => AppColors.adapt(accent);
}
