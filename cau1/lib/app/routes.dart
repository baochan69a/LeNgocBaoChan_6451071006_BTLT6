import 'package:flutter/material.dart';
import '../views/about_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/about': (context) => AboutScreen(),
  };
}
