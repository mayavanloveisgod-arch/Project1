import 'package:flutter/material.dart';

import 'demos.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          final item = cartItems[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(item.image ?? '',
                  width: 50, height: 50, fit: BoxFit.contain),
              title: Text(item.title ?? ''),
              subtitle: Text("₹${item.price}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  cartItems.removeAt(index);
                  (context as Element).markNeedsBuild();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Item removed from cart")),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}