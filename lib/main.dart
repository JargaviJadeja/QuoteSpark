import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:quotesparkv2/screens/onboarding/dashboard_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'routes/app_routes.dart';
import 'firebase_options.dart';

// Screens
import 'screens/onboarding/splash_screen.dart';
import 'screens/onboarding/intro_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  WidgetsFlutterBinding.ensureInitialized();


  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization error: $e");
  }
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
  runApp(const QuoteSparkApp());
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuoteSpark',
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
      ),
      home: isLoggedIn ? const DashboardScreen(userId: 'userId',) : const SplashScreen(),
    );
  }
}

class QuoteSparkApp extends StatelessWidget {
  const QuoteSparkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuoteSpark',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primaryColor: const Color(0xFF2F80ED),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),

      initialRoute: AppRoutes.splash,

      /// ✅ STATIC ROUTES
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.intro: (context) => const IntroScreen(),

        // 🔥 merge all other static routes
        ...AppRoutes.routes,
      },

      /// 🔥 REQUIRED FOR DASHBOARD (dynamic userId)
      onGenerateRoute: AppRoutes.onGenerateRoute,

      /// (optional but helpful)
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
      },
    );
  }
}








