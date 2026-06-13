import 'package:evently_final/providers/language_provider.dart';
import 'package:evently_final/providers/theme_provider.dart';
import 'package:evently_final/ui/core/thems/app_dark.dart';
import 'package:evently_final/ui/core/thems/app_light.dart';
import 'package:evently_final/ui/screens/create_event.dart';
import 'package:evently_final/ui/screens/edit_event.dart';
import 'package:evently_final/ui/screens/event_details.dart';
import 'package:evently_final/ui/screens/home_tab.dart';
import 'package:evently_final/ui/screens/login.dart';
import 'package:evently_final/ui/screens/love_tab.dart';
import 'package:evently_final/ui/screens/onboarding.dart';
import 'package:evently_final/ui/screens/profile_tab.dart';
import 'package:evently_final/ui/screens/register.dart';
import 'package:evently_final/ui/screens/reset_password.dart';
import 'package:evently_final/ui/screens/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() {

  runApp(
      MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),

      ],
      child: const MyApp(),

  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<LanguageProvider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(393,841),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context,child)=> MaterialApp(
        title: 'Evently',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeProvider.currentTheme,
        localizationsDelegates: [
          AppLocalizations.delegate, // Add this line
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          Locale('en'),
          Locale('ar'),
        ],
        locale: Locale(languageProvider.currentLocale),
        routes: {
          Splash.routeName: (_) => Splash(),
          OnBoarding.routeName: (_) => OnBoarding(),
          Login.routeName: (_) => Login(),
          Register.routeName: (_) => Register(),
          ResetPassword.routeName: (_) => ResetPassword(),
          HomeTab.routeName: (_) => HomeTab(),
          LoveTab.routeName: (_) => LoveTab(),
          ProfileTab.routeName: (_) => ProfileTab(),
          CreateEventScreen.routeName: (_) => CreateEventScreen(),
          EventDetails.routeName: (_) => EventDetails(),
          EditEvent.routeName: (_) => EditEvent(),

        },
        home: Splash(),
      ),
    );
    }
}