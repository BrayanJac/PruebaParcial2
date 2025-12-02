import 'package:flutter/material.dart';
import '../view/home_page.dart';

class AppRoutes {
  static const home = '/';

  static Map<String, WidgetBuilder> routes = {
    home: (_) => const HomePage(),
  };
}
