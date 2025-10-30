import 'package:flutter/material.dart';

class Shake extends StatefulWidget {
  const Shake({super.key});

  @override
  State<Shake> createState() => _ShakeState();
}

class _ShakeState extends State<Shake> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flipkart"),
        backgroundColor: Colors.grey,
        actions: const [
          Icon(Icons.shopping_cart), // Fixed invalid icon
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              "assets/img_7.png", // Fixed: use Image.asset for local assets
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Samsung Galaxy S22 Ultra 5G (Black, 8GB RAM, 1TB ROM)",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.green),
                      const SizedBox(width: 4),
                      Text(
                        "4.2 (4000 ratings)",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "₹1,50,000",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green),
                  ),
                  const Text(
                    "₹1,70,000",
                    style: TextStyle(decoration: TextDecoration.lineThrough),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "EMI ₹1,500/month (6 months)",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 10),
                  const Divider(),
                  const Text(
                    "Delivery to Mayavan, 642206",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Text("Delivery by 10 Dec, Sunday"),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Column(
                        children: [
                          Icon(Icons.local_shipping),
                          Text("7 Days Delivery"),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.money),
                          Text("Cash on Delivery"),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.verified_user),
                          Text("F-Assured"),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(8),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Add EMI functionality
                },
                child: const Text("Pay with EMI"),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Add Buy Now functionality
                },
                style:
                ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text("Buy Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
