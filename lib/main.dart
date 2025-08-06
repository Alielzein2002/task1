import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'screens/login_page.dart';
import '../services/favourites_controller.dart';
import 'screens/main_navigation_screen.dart'; 
import 'screens/favourites_screen.dart'; 
import 'screens/technology_category_screen.dart';
import 'screens/movies_screen.dart';
import 'screens/food_category_screen.dart';
import 'screens/live_category_screen.dart';
import 'app_themes.dart';
import 'services/theme_manager.dart';
import 'app_localizations.dart'; // NEW: Import the manual localization file
void main() {
  
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavouritesController()),
        ChangeNotifierProvider(create: (_) => ThemeManager()),
        ChangeNotifierProvider(create: (_) => LanguageManager()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    final languageManager = Provider.of<LanguageManager>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeManager.themeMode,
      
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
        Locale('fr'),
      ],
      locale: languageManager.locale,
      
      // The app now starts directly on the login page.
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(builder: (context) => const LoginPage());
          case '/main_navigation':
            return MaterialPageRoute(builder: (context) => const MainNavigationScreen());
          case '/technology':
            return MaterialPageRoute(builder: (context) => const TechnologyCategoryScreen());
          case '/movies':
            return MaterialPageRoute(builder: (context) => const MoviesScreen());
          case '/food':
            return MaterialPageRoute(builder: (context) => const FoodCategoryScreen());
          case '/live':
            return MaterialPageRoute(builder: (context) => const LiveCategoryScreen());
          case '/favourites':
            // The FavouritesScreen itself will now handle the login check
            return MaterialPageRoute(builder: (context) => const FavouritesScreen());
          default:
            return MaterialPageRoute(builder: (context) => const LoginPage());
        }
      },
    );
  }
}

// The LanguageManager class is defined here.
class LanguageManager extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  void setLocale(Locale newLocale) {
    if (_locale != newLocale) {
      _locale = newLocale;
      notifyListeners();
    }
  }

  void toggleLanguage() {
    if (_locale.languageCode == 'en') {
      setLocale(const Locale('ar'));
    } else {
      setLocale(const Locale('en'));
    }
  }
}