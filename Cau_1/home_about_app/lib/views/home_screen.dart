import 'package:flutter/material.dart';
import 'package:home_about_app/models/route_names.dart';
import 'package:home_about_app/widgets/nav_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: NavButton(
          label: 'Go to About',
          onPressed: () {
            Navigator.pushNamed(context, RouteNames.about);
          },
        ),
      ),
    );
  }
}
