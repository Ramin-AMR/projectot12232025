import 'package:flutter/material.dart';
import 'package:automobile/basket.dart';

class BasketPage extends StatelessWidget {
  const BasketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Basket")),
      body: basket.isEmpty
          ? const Center(child: Text("Basket is empty"))
          : ListView.builder(
              itemCount: basket.length,
              itemBuilder: (context, index) {
                final product = basket[index];
                return ListTile(
                  leading: Image.asset(product.categories, width: 40),
                  title: Text(product.products),
                  subtitle: Text('${product.sales} dollars.'),
                );
              },
            ),
    );
  }
}
