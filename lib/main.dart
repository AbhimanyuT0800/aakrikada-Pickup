import 'package:aakrikada_pickup/features/auth/controller/language_provider.dart';
import 'package:aakrikada_pickup/features/auth/services/lang_shared_pref_services.dart';
import 'package:aakrikada_pickup/features/auth/view/pages/choose_lang_page.dart';
import 'package:aakrikada_pickup/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // initialize shared pref
  await LangSharedPrefService.initializePref();

  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});
  // scaffold messager key
  static final scaffoldMessagerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      // change font style for whole app
      theme: ThemeData(fontFamily: 'Roboto'),

      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // choose app language from shared pref// Default its 'en'
      locale: Locale(ref.watch(appLanguageProvider)),
      supportedLocales: [Locale('en'), Locale('hi'), Locale('ml')],
      scaffoldMessengerKey: scaffoldMessagerKey,
      home: ChooseLangPage(),
    );
  }
}
