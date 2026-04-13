import 'package:flutter/material.dart';
import '../models/page_model.dart';
import '../widgets/next_button.dart';

class HomeView extends StatelessWidget {
  static const String routeName = '/';

  const HomeView({super.key});

  static final PageModel _pageData = const PageModel(
    title: 'Home Screen',
    description: 'Đây là màn hình Home.\nNhấn "Next" để đến Page 1.',
    nextRoute: '/page1',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home_rounded, size: 80, color: Colors.indigo),
            const SizedBox(height: 24),
            Text(
              _pageData.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _pageData.description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            NextButton(
              label: 'Next →',
              onPressed: () {
                Navigator.pushNamed(context, _pageData.nextRoute!);
              },
            ),
          ],
        ),
      ),
    );
  }
}
