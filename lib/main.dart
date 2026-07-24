import 'package:exercise_projects/core/routing/routing.dart';
import 'package:exercise_projects/features/admin/admin_login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'Localization/l10n/app_localization.dart';


Locale currentLocale = const Locale("en");

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     
    
     
     initialRoute: Routes.landingPages,
      onGenerateRoute: Routes.onGenerateRoute,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        fontFamily: "Tajawal",
      ),

      locale: currentLocale,
      supportedLocales: const [Locale("en"), Locale("ar")],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
    );
  }
}