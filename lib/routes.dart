import 'package:flutter/material.dart';
import 'src/features/auth/presentation/login_screen.dart';
import 'src/features/auth/presentation/otp_screen.dart';
import 'src/features/home/presentation/home_screen.dart';

class AppRoutes {
  static const initial = '/login';

  static Map<String, WidgetBuilder> routes = {
    '/login': (_) => const LoginScreen(),
    '/otp': (context) {
      final phone = ModalRoute.of(context)!.settings.arguments as String;
      return OtpScreen(phone: phone);
    },
    '/home': (_) => const HomeScreen(),
  };
}
