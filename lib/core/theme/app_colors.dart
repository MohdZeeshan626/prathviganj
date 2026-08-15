import 'package:flutter/material.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.tableHeader,
    required this.iconWash,
    required this.iconWashNeutral,
    required this.textPrimary,
    required this.textSecondary,
    required this.hint,
    required this.icon,
    required this.iconMuted,
    required this.border,
    required this.divider,
    required this.dashBorder,
    required this.civicNavy,
    required this.shadow,
    required this.noticePaper,
    required this.noticeBoard,
    required this.noticePaperEdge,
    required this.noticeFeatured,
  });

  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color tableHeader;
  final Color iconWash;
  final Color iconWashNeutral;
  final Color textPrimary;
  final Color textSecondary;
  final Color hint;
  final Color icon;
  final Color iconMuted;
  final Color border;
  final Color divider;
  final Color dashBorder;
  final Color civicNavy;
  final Color shadow;
  final Color noticePaper;
  final Color noticeBoard;
  final Color noticePaperEdge;
  final Color noticeFeatured;

  static const light = AppPalette(
    background: Color(0xFFF7F7F8),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFE8EAED),
    tableHeader: Color(0xFFF3F4F6),
    iconWash: Color(0xFFE8F1FA),
    iconWashNeutral: Color(0xFFF1F3F5),
    textPrimary: Color(0xFF1C1917),
    textSecondary: Color(0xFF57534E),
    hint: Color(0xFF9CA3AF),
    icon: Color(0xFF1C1917),
    iconMuted: Color(0xFF8A8580),
    border: Color(0xFFE5E7EB),
    divider: Color(0xFFD6D3D1),
    dashBorder: Color(0xFFCBD5E1),
    civicNavy: Color(0xFF001A3F),
    shadow: Color(0x14000000),
    noticePaper: Color(0xFFFFFCF7),
    noticeBoard: Color(0xFFF4EFE6),
    noticePaperEdge: Color(0xFFE8DFD2),
    noticeFeatured: Color(0xFFFFF5F5),
  );

  static const dark = AppPalette(
    background: Color(0xFF0F1115),
    surface: Color(0xFF1A1D24),
    surfaceMuted: Color(0xFF2A2E36),
    tableHeader: Color(0xFF242830),
    iconWash: Color(0xFF1E2A38),
    iconWashNeutral: Color(0xFF2A2E36),
    textPrimary: Color(0xFFF5F5F4),
    textSecondary: Color(0xFFA8A29E),
    hint: Color(0xFF78716C),
    icon: Color(0xFFF5F5F4),
    iconMuted: Color(0xFFA8A29E),
    border: Color(0xFF3F4450),
    divider: Color(0xFF3F4450),
    dashBorder: Color(0xFF4B5160),
    civicNavy: Color(0xFF152A4A),
    shadow: Color(0x66000000),
    noticePaper: Color(0xFF242018),
    noticeBoard: Color(0xFF16140F),
    noticePaperEdge: Color(0xFF3D362C),
    noticeFeatured: Color(0xFF2C1C1C),
  );

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceMuted,
    Color? tableHeader,
    Color? iconWash,
    Color? iconWashNeutral,
    Color? textPrimary,
    Color? textSecondary,
    Color? hint,
    Color? icon,
    Color? iconMuted,
    Color? border,
    Color? divider,
    Color? dashBorder,
    Color? civicNavy,
    Color? shadow,
    Color? noticePaper,
    Color? noticeBoard,
    Color? noticePaperEdge,
    Color? noticeFeatured,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      tableHeader: tableHeader ?? this.tableHeader,
      iconWash: iconWash ?? this.iconWash,
      iconWashNeutral: iconWashNeutral ?? this.iconWashNeutral,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      hint: hint ?? this.hint,
      icon: icon ?? this.icon,
      iconMuted: iconMuted ?? this.iconMuted,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      dashBorder: dashBorder ?? this.dashBorder,
      civicNavy: civicNavy ?? this.civicNavy,
      shadow: shadow ?? this.shadow,
      noticePaper: noticePaper ?? this.noticePaper,
      noticeBoard: noticeBoard ?? this.noticeBoard,
      noticePaperEdge: noticePaperEdge ?? this.noticePaperEdge,
      noticeFeatured: noticeFeatured ?? this.noticeFeatured,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return t < 0.5 ? this : other;
  }
}

/// Brand colors stay fixed. Surface / text / icon colors follow the active theme.
abstract final class AppColors {
  static AppPalette _palette = AppPalette.light;

  static void bind(AppPalette palette) => _palette = palette;

  static bool get isDark => _palette.background.computeLuminance() < 0.5;

  static const Color primary = Color(0xFFBF0000);
  static const Color primaryDark = Color(0xFF8A0000);
  static const Color primaryLight = Color(0xFFE53935);

  static const Color navy = Color(0xFF1A237E);
  static const Color accentBlue = Color(0xFF007AFF);

  static const Color gold = Color(0xFFD5A103);
  static const Color linkGreen = Color(0xFF0F6B7A);
  static const Color linkBlue = Color(0xFF2F4176);
  static const Color linkCyan = Color(0xFF0076B7);
  static const Color linkPink = Color(0xFF7A2E4A);

  static Color get background => _palette.background;
  static Color get surface => _palette.surface;
  static Color get surfaceMuted => _palette.surfaceMuted;
  static Color get tableHeader => _palette.tableHeader;
  static Color get iconWash => _palette.iconWash;
  static Color get iconWashNeutral => _palette.iconWashNeutral;

  static Color get textPrimary => _palette.textPrimary;
  static Color get textSecondary => _palette.textSecondary;
  static Color get hint => _palette.hint;
  static Color get icon => _palette.icon;
  static Color get iconMuted => _palette.iconMuted;

  static Color get civicNavy => _palette.civicNavy;

  /// Navy used as icon or text (not as a filled bar). Lightens in dark theme.
  static Color get ink => adapt(const Color(0xFF001A3F));

  static Color get shadow => _palette.shadow;
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onNavy = Color(0xFFFFFFFF);

  static Color get border => _palette.border;
  static Color get divider => _palette.divider;
  static Color get dashBorder => _palette.dashBorder;

  static const Color success = Color(0xFF166534);
  static const Color warning = Color(0xFFB45309);
  static const Color marker = Color(0xFFE53935);

  static const List<Color> accents = [
    primary,
    navy,
    gold,
    linkGreen,
    linkBlue,
    linkPink,
    warning,
  ];

  /// Brand color tuned so icons and labels stay visible on the current surface.
  static Color adapt(Color color) {
    if (!isDark) return color;
    if (_contrast(color, _palette.surface) >= 4.5) return color;
    final hsl = HSLColor.fromColor(color);
    return hsl.withLightness(hsl.lightness < 0.35 ? 0.72 : 0.78).toColor();
  }

  /// Soft icon-circle wash that stays visible in both themes.
  static Color wash(Color color) {
    return adapt(color).withValues(alpha: isDark ? 0.24 : 0.12);
  }

  static double _contrast(Color a, Color b) {
    final l1 = a.computeLuminance();
    final l2 = b.computeLuminance();
    final light = l1 > l2 ? l1 : l2;
    final dark = l1 > l2 ? l2 : l1;
    return (light + 0.05) / (dark + 0.05);
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}

abstract final class AppNoticeColors {
  static Color get paper => AppColors._palette.noticePaper;
  static Color get board => AppColors._palette.noticeBoard;
  static Color get paperEdge => AppColors._palette.noticePaperEdge;
  static Color get featuredWash => AppColors._palette.noticeFeatured;

  static const Color pin = Color(0xFFC62828);
  static const Color pinGold = Color(0xFFFFD54F);
  static const Color pinHighlight = Color(0xFFFF8A80);
  static const Color pinShade = Color(0xFF8E0000);
  static const Color pinRing = Color(0xFFFFCDD2);
  static const Color plaqueTop = Color(0xFF1B2A4A);
  static const Color plaqueBottom = Color(0xFF0A1224);
  static const Color chipBorder = Color(0xFFE4DCD0);
  static const Color shadow = Color(0xFF3E2723);

  static const Color important = Color(0xFFE53935);
  static const Color importantBg = Color(0xFFFDECEA);
  static const Color importantFg = Color(0xFFC62828);

  static const Color tender = Color(0xFF1E88E5);
  static const Color tenderBg = Color(0xFFE7F3FF);
  static const Color tenderFg = Color(0xFF1565C0);

  static const Color press = Color(0xFFF9A825);
  static const Color pressBg = Color(0xFFFFF4E5);

  static const Color formBg = Color(0xFFFFF8E1);

  static const Color alert = Color(0xFF00897B);
  static const Color alertBg = Color(0xFFE0F2F1);
  static const Color alertFg = Color(0xFF00695C);
}
