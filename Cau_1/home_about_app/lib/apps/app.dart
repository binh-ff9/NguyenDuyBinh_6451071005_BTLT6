import 'package:flutter/material.dart';
import '../models/route_names.dart';
import '../views/home_screen.dart';
import '../views/about_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Company App',
      initialRoute: RouteNames.home, // Màn hình mặc định khi mở app
      routes: {
        RouteNames.home: (context) => const HomeScreen(),
        RouteNames.about: (context) => const AboutScreen(),
      },
    );
  }
}
