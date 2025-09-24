import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medilink/constants/routes.dart';
import 'package:medilink/constants/theme.dart';
import 'package:medilink/providers/user_provider.dart';
import 'package:medilink/screens/doctor_application_screen.dart';
import 'package:medilink/screens/home_screen.dart';
import 'package:medilink/screens/login_screen.dart';
import 'package:medilink/screens/signup_screen.dart';
import 'package:medilink/screens/welcome_screen.dart';

void main() {
  runApp(const ProviderScope(child: MedilinkApp()));
}

class MedilinkApp extends ConsumerWidget {
  const MedilinkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = GoRouter(
      initialLocation: AppRoutes.welcome,
      routes: [
        GoRoute(
          path: AppRoutes.welcome,
          builder: (context, state) => const WelcomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: AppRoutes.signup,
          builder: (context, state) => const SignupScreen(),
        ),
        GoRoute(
          path: AppRoutes.doctorApplication,
          builder: (context, state) => const DoctorApplicationScreen(),
        ),
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomeScreen(),
        ),
      ],
      redirect: (context, state) {
        final user = ref.read(userProvider);
        final isLoggedIn = user != null;

        if (!isLoggedIn) {
          if (state.matchedLocation == AppRoutes.welcome ||
              state.matchedLocation == AppRoutes.login ||
              state.matchedLocation == AppRoutes.signup) {
            return null;
          }
          return AppRoutes.welcome;
        }

        if (isLoggedIn) {
          if (state.matchedLocation == AppRoutes.welcome ||
              state.matchedLocation == AppRoutes.login ||
              state.matchedLocation == AppRoutes.signup) {
            return AppRoutes.home;
          }
        }

        return null;
      },
    );

    return MaterialApp.router(
      title: 'Medilink',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppTheme.primaryBlue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          elevation: 8,
          indicatorColor: AppTheme.primaryBlue.withOpacity(0.2),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
      ),
      routerConfig: router,
    );
  }
}
