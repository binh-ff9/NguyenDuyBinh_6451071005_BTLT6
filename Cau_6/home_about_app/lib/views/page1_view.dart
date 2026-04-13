import 'package:flutter/material.dart';
import '../models/page_model.dart';
import '../widgets/next_button.dart';

class Page1View extends StatelessWidget {
  static const String routeName = '/page1';

  const Page1View({super.key});

  static final PageModel _pageData = const PageModel(
    title: 'Page 1',
    description: 'Đây là màn hình Page 1.\nNhấn "Next" để đến Page 2.',
    nextRoute: '/page2',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FFF4),
      appBar: AppBar(
        title: const Text('Page 1'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.looks_one_rounded, size: 80, color: Colors.teal),
            const SizedBox(height: 24),
            Text(
              _pageData.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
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
              color: Colors.teal,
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
