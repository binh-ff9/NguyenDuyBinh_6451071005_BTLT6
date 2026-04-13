import 'package:flutter/material.dart';
import '../models/page_model.dart';
import '../widgets/next_button.dart';

class Page2View extends StatelessWidget {
  static const String routeName = '/page2';

  const Page2View({super.key});

  static const PageModel _pageData = PageModel(
    title: 'Page 2',
    description: 'Đây là màn hình Page 2.\nNhấn "Go Home" để quay về Home\n(bỏ qua Page 1).',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        title: const Text('Page 2'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.looks_two_rounded, size: 80, color: Colors.deepOrange),
            const SizedBox(height: 24),
            Text(
              _pageData.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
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
              label: '🏠 Go Home',
              color: Colors.deepOrange,
              onPressed: () {
                // popUntil → bỏ qua Page1, quay thẳng về Home (route '/')
                Navigator.popUntil(
                  context,
                  ModalRoute.withName('/'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
