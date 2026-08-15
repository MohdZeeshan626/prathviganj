import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_strings.dart';

enum AppLang { english, hindi }

class AppL10n {
  const AppL10n(this.lang);

  final AppLang lang;

  bool get isHindi => lang == AppLang.hindi;

  String t(String key, [Map<String, String>? params]) {
    final table = isHindi ? hiStrings : enStrings;
    var value = table[key] ?? enStrings[key] ?? key;
    params?.forEach((k, v) {
      value = value.replaceAll('{$k}', v);
    });
    return value;
  }

  String label(String id) {
    const aliases = {
      'property_tax': 'house_tax',
      'know_house_id': 'house_id',
      'about_np': 'history',
    };
    return t(aliases[id] ?? id);
  }

  String heading(String raw) {
    const map = {
      'Key functions': 'key_functions',
      'Centralized work': 'centralized_work',
      'Decentralized work': 'decentralized_work',
      'Mandate': 'mandate',
    };
    return t(map[raw] ?? raw);
  }

  String leaderName(int index) {
    const keys = ['cm_name', 'minister_name', 'chairperson_name', 'eo_name'];
    if (index < 0 || index >= keys.length) return '';
    return t(keys[index]);
  }

  String leaderTitle(int index) {
    const keys = ['cm_title', 'minister_title', 'chairperson_title', 'eo_title'];
    if (index < 0 || index >= keys.length) return '';
    return t(keys[index]);
  }

  String wardName(int number) => t('ward_$number');

  String wardOption(int number) => '$number / ${wardName(number)}';

  String subject(String value) => t('subject_${value.toLowerCase()}');

  String formatNoticeDate(String raw) {
    if (raw.isEmpty) return '';
    final dt = DateTime.tryParse(raw);
    if (dt == null) return raw;
    return '${t('month_${dt.month}')} ${dt.day}, ${dt.year}';
  }
}

class LanguageController extends ChangeNotifier {
  static const _key = 'app_lang';

  AppLang lang = AppLang.english;

  bool get isHindi => lang == AppLang.hindi;
  Locale get locale => isHindi ? const Locale('hi') : const Locale('en');
  AppL10n get l10n => AppL10n(lang);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    lang = prefs.getString(_key) == 'hi' ? AppLang.hindi : AppLang.english;
    notifyListeners();
  }

  Future<void> setLang(AppLang value) async {
    if (lang == value) return;
    lang = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, value == AppLang.hindi ? 'hi' : 'en');
  }
}

class LanguageScope extends InheritedNotifier<LanguageController> {
  const LanguageScope({
    super.key,
    required LanguageController controller,
    required super.child,
  }) : super(notifier: controller);

  static LanguageController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LanguageScope>();
    assert(scope != null, 'LanguageScope not found');
    return scope!.notifier!;
  }
}

extension L10nContext on BuildContext {
  LanguageController get langController => LanguageScope.of(this);
  AppL10n get l10n => LanguageScope.of(this).l10n;
  String t(String key, [Map<String, String>? params]) => l10n.t(key, params);
}
