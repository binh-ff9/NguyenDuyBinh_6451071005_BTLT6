import 'package:flutter/material.dart';
import '../views/home_view.dart';
import '../views/page1_view.dart';
import '../views/page2_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation Stack Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      // Named routes — key để dùng Navigator.pushNamed & popUntil
      initialRoute: HomeView.routeName,
      routes: {
        HomeView.routeName: (context) => const HomeView(),
        Page1View.routeName: (context) => const Page1View(),
        Page2View.routeName: (context) => const Page2View(),
      },
    );
  }
}
