import 'package:flutter/material.dart';
import '../view/auth/login_oficial_screen.dart';
import '../view/home/cartera_diaria_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String cartera = '/cartera';

  static Map<String, WidgetBuilder> get routes {
    return {
      login: (context) => const LoginOficialScreen(),
      cartera: (context) => const CarteraDiariaScreen(),
    };
  }
}
