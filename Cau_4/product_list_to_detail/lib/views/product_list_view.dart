import 'package:flutter/material.dart';
import 'package:home_about_app/models/product.dart';
import 'package:home_about_app/views/product_detail_view.dart';
import 'package:home_about_app/widgets/product_card.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sản phẩm nổi bật')),
      body: ListView.builder(
        itemCount: mockProducts.length,
        itemBuilder: (context, index) {
          final p = mockProducts[index];
          return ProductCard(
            product: p,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailView(product: p),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
