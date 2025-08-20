import 'package:flutter/material.dart';
import 'package:news_iti/presentation/articles_screen.dart';

class RouteManger {
  static const String articles = '/articles';

  static Route router(RouteSettings setting) {
    switch (setting.name) {
      case articles:
        return MaterialPageRoute(
          builder: (context) => ArticlesScreen(),
          settings: setting,
        );
      default:
        return MaterialPageRoute(
          builder:
              (context) => Scaffold(
                body: Center(
                  child: Text(
                    'page not found',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
        );
    }
  }
}
