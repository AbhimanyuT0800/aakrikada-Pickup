import 'package:aakrikada_pickup/features/auth/services/lang_shared_pref_services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'language_provider.g.dart';

@riverpod
class AppLanguage extends _$AppLanguage {
  @override
  String build() {
    // provider state will be selected language
    return LangSharedPrefService.getPrefLang();
  }

  Future<void> updatelang(String lang) async {
    // update selected lang
    await LangSharedPrefService.updateLang(lang);
    state = lang;
  }

  String getPrefLang() {
    return LangSharedPrefService.getPrefLang();
  }
}
