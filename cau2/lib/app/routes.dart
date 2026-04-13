import 'package:flutter/material.dart';
import '../views/profile_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/profile': (context) => ProfileScreen(),
  };
}
