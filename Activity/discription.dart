import 'package:flutter/material.dart';

import 'Cart page.dart';
import 'demos.dart';

class ProductDetail extends StatefulWidget {
  final Ecom product;
  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  bool addedToCart = false;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          product.title ?? 'Product Details',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white,
              width: double.infinity,
              height: 300,
              child: Hero(
                tag: product.id!,
                child: Image.network(product.image ?? '', fit: BoxFit.contain),
              ),
            ),
            Container(
              color: Colors.white,
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title ?? '',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green[700],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star,
                                size: 14, color: Colors.white),
                            const SizedBox(width: 4),
                            Text("${product.rating?.rate}",
                                style: const TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text("(${product.rating?.count} reviews)",
                          style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text("₹${product.price}",
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.green)),
                  const SizedBox(height: 15),
                  const Text("Product Description",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  Text(product.description ?? '',
                      style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: addedToCart
                    ? null
                    : () {
                  setState(() {
                    addedToCart = true;
                    cartItems.add(product);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Added to Cart!"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                icon: const Icon(Icons.shopping_cart_outlined),
                label: Text(addedToCart ? "Added" : "Add to Cart"),
                style: ElevatedButton.styleFrom(
                    backgroundColor:
                    addedToCart ? Colors.grey : Colors.orange[800]),
              ),
            ),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.flash_on),
                label: const Text("Buy Now"),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}