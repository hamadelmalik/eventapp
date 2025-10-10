import 'package:bot_toast/bot_toast.dart';
import 'package:event_app_c16_sat/core/route/app_route.dart';
import 'package:event_app_c16_sat/core/route/page_routes_name.dart';
import 'package:event_app_c16_sat/core/servixes/loading_service.dart';
import 'package:event_app_c16_sat/core/theme/app_theme_manager.dart';
import 'package:event_app_c16_sat/firebase_options.dart';
import 'package:event_app_c16_sat/l10n/app_localizations.dart';
import 'package:event_app_c16_sat/modules/app_manager/app_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const MyApp(),
    ),
  );
  configLoading();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    //final provideLanguage =Provider.of<AppProvider>(context).currentLanguage;
    final provider =Provider.of<AppProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppThemeManager.lightTheme,
      darkTheme: AppThemeManager.darkTheme,
      themeMode: provider.currentTheme,
      locale: Locale(provider.currentLanguage),
      localizationsDelegates: [
        AppLocalizations.delegate, // ✅ REQUIRED
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: [
        Locale('en'), // English
        Locale('ar'), // Spanish
      ],
      initialRoute: PageRouteName.initial,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      builder: EasyLoading.init(builder: BotToastInit()),
    );
  }
}
