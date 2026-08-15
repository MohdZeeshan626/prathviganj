import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppRadii {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 14;
  static const double xl = 16;
  static const double xxl = 18;

  static BorderRadius get card => BorderRadius.circular(xl);
  static BorderRadius get field => BorderRadius.circular(lg);
  static BorderRadius get chip => BorderRadius.circular(20);
  static BorderRadius get sheet => const BorderRadius.vertical(top: Radius.circular(24));
}

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double screenBottom = 32;

  static const EdgeInsets screen = EdgeInsets.fromLTRB(20, 16, 20, 32);
  static const EdgeInsets screenTight = EdgeInsets.fromLTRB(16, 16, 16, 32);
}

abstract final class AppIconSize {
  static const double sm = 18;
  static const double md = 22;
  static const double lg = 26;
  static const double tile = 22;
  static const double pin = 44;
  static const double boxSm = 38;
  static const double boxMd = 44;
  static const double boxLg = 52;
}

abstract final class AppShadows {
  static List<BoxShadow> get soft => [
        BoxShadow(
          color: AppColors.shadow,
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
      ];
}
