// import 'package:flutter/material.dart';
//
//
// import '../screens/onboarding/categories_screen.dart';
// import '../screens/onboarding/dashboard_screen.dart';
// import '../screens/onboarding/explore_screen.dart';
// import '../screens/onboarding/notification_screen.dart';
// import '../screens/onboarding/splash_screen.dart';
// import '../screens/onboarding/intro_screen.dart';
// import '../screens/onboarding/name_screen.dart';
// import '../screens/onboarding/personalize_topics_screen.dart';
// import '../screens/onboarding/welcome_screen.dart';
// import '../screens/onboarding/notification_time_screen.dart';
//
// class AppRoutes {
//   // Route names
//   static const String splash = '/';
//   static const String intro = '/intro';
//   static const String name = '/name';
//   static const String personalize = '/personalize';
//   static const String welcome = '/welcome';
//   static const String notificationTime = '/notification-time';
//   static const dashboard = '/dashboard';
//   static const explore = '/explore';
//   static const notification = '/notification';
//   static const categories = '/CategoriesScreen';
//
//   // ✅ REGISTER ALL ROUTES HERE
//   static final Map<String, WidgetBuilder> routes = {
//     splash: (context) => const SplashScreen(),
//     intro: (context) => const IntroScreen(),
//     name: (context) => const NameScreen(),
//     personalize: (context) => const PersonalizeTopicsScreen(),
//     welcome: (context) => const WelcomeScreen(),
//     notificationTime: (context) => const NotificationTimeScreen(),
//     dashboard: (context) => DashboardScreen(userId: 'userId'),
//     explore: (context) => const ExploreScreen(userId: 'userId',),
//     notification : (context) => const NotificationScreen(),
//     categories : (context) => const CategoriesScreen(),
//   };
// }
//
//
//
//
//
// //
// // //real gpt versio lasttt
// //
// //
// // import 'package:flutter/material.dart';
// //
// // import '../screens/onboarding/dashboard_screen.dart';
// // import '../screens/onboarding/notification_screen.dart';
// // import '../screens/onboarding/splash_screen.dart';
// // import '../screens/onboarding/intro_screen.dart';
// // import '../screens/onboarding/name_screen.dart';
// // import '../screens/onboarding/personalize_topics_screen.dart';
// // import '../screens/onboarding/welcome_screen.dart';
// // import '../screens/onboarding/notification_time_screen.dart';
// //
// // class AppRoutes {
// //   // Route names
// //   static const String splash = '/';
// //   static const String intro = '/intro';
// //   static const String name = '/name';
// //   static const String personalize = '/personalize';
// //   static const String welcome = '/welcome';
// //   static const String notificationTime = '/notification-time';
// //   static const dashboard = '/dashboard';
// //   static const notification = '/notification';
// //
// //   // ✅ STATIC ROUTES (that don't need dynamic arguments)
// //   static final Map<String, WidgetBuilder> staticRoutes = {
// //     splash: (context) => const SplashScreen(),
// //     intro: (context) => const IntroScreen(),
// //     name: (context) => const NameScreen(),
// //     personalize: (context) => const PersonalizeTopicsScreen(),
// //     welcome: (context) => const WelcomeScreen(),
// //     notificationTime: (context) => const NotificationTimeScreen(),
// //     notification: (context) => const NotificationScreen(),
// //   };
// //
// //   // ✅ DYNAMIC ROUTES (for screens that require userId)
// //   static Route<dynamic> onGenerateRoute(RouteSettings settings) {
// //     final args = settings.arguments;
// //
// //     switch (settings.name) {
// //       case AppRoutes.dashboard:
// //         final userId = settings.arguments as String?;
// //         if (userId == null) {
// //           debugPrint('⚠️ No userId received');
// //           return MaterialPageRoute(
// //             builder: (_) => Scaffold(body: Center(child: Text('No user found'))),
// //           );
// //         }
// //         return MaterialPageRoute(
// //           builder: (_) => DashboardScreen(userId: userId),
// //         );
// //         return _errorRoute();
// //
// //       default:
// //       // fallback to static routes
// //         if (staticRoutes.containsKey(settings.name)) {
// //           return MaterialPageRoute(
// //             builder: staticRoutes[settings.name]!,
// //           );
// //         }
// //         return _errorRoute();
// //     }
// //   }
// //
// //   static Route<dynamic> _errorRoute() {
// //     return MaterialPageRoute(
// //       builder: (_) => Scaffold(
// //         body: Center(child: Text('Page not found')),
// //       ),
// //     );
// //   }
// // }
// //
// //
// //
// //
//
//
//
//
//
//
//


















import 'package:flutter/material.dart';

import '../screens/onboarding/categories_screen.dart';
import '../screens/onboarding/contact_us_screen.dart';
import '../screens/onboarding/dashboard_screen.dart';
import '../screens/onboarding/developers_screen.dart';
import '../screens/onboarding/explore_screen.dart';
import '../screens/onboarding/notification_screen.dart';
import '../screens/onboarding/privacy_policy_screen.dart';
import '../screens/onboarding/settings_screen.dart';
import '../screens/onboarding/splash_screen.dart';
import '../screens/onboarding/intro_screen.dart';
import '../screens/onboarding/name_screen.dart';
import '../screens/onboarding/personalize_topics_screen.dart';
import '../screens/onboarding/welcome_screen.dart';
import '../screens/onboarding/notification_time_screen.dart';

class AppRoutes {
  // Route names
  static const String splash = '/';
  static const String intro = '/intro';
  static const String name = '/name';
  static const String personalize = '/personalize';
  static const String welcome = '/welcome';
  static const String notificationTime = '/notification-time';
  static const String dashboard = '/dashboard';
  static const String explore = '/explore';
  static const String notification = '/notification';
  static const String categories = '/categories';
  static const settings = '/settings';
  static const contactus = '/contactus';
  static const String privacy = '/privacy';
  static const String developer = '/developer';



  /// ✅ STATIC ROUTES (no arguments needed)
  static final Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    intro: (context) => const IntroScreen(),
    name: (context) => const NameScreen(),
    personalize: (context) => const PersonalizeTopicsScreen(),
    welcome: (context) => const WelcomeScreen(),
    notificationTime: (context) => const NotificationTimeScreen(),
    notification: (context) => const NotificationScreen(),
    categories: (context) => const CategoriesScreen(),
    settings: (context) => const SettingsScreen(userId: 'widget.userId',),
    contactus: (context) => const ContactUsScreen(),
    privacy: (context) => const PrivacyPolicyScreen(),
    developer: (context) => const DevelopersScreen(),
  };

  /// ✅ DYNAMIC ROUTES (IMPORTANT 🔥)
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {

    /// 🔥 DASHBOARD (needs userId)
      case dashboard:
        final userId = args as String?;
        if (userId == null) {
          return _errorRoute("No userId passed to Dashboard");
        }
        return MaterialPageRoute(
          builder: (_) => DashboardScreen(userId: userId),
        );

    /// 🔥 EXPLORE (needs userId)
      case explore:
        final userId = args as String?;
        if (userId == null) {
          return _errorRoute("No userId passed to Explore");
        }
        return MaterialPageRoute(
          builder: (_) => ExploreScreen(userId: userId),
        );

      default:
        return _errorRoute("Route not found");
    }
  }

  /// ❌ ERROR SCREEN
  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
          child: Text(message),
        ),
      ),
    );
  }
}