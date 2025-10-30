import 'package:flutter/material.dart';


class ProductPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flipkart'),
        backgroundColor: Colors.blue,
        actions: [
          Icon(Icons.shopping_cart),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child:
        Column(
          children: [
            Image.asset(
              'assets/img_7.png',
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Samsung Galaxy s22 ultra 5G (,Black 1TB GB) (8 GB RAM)",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.green),
                      Text("4.2 (2,865 ratings)", style: TextStyle(color: Colors.grey[700])),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "₹1,50,000",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                  Text(
                    "₹1,70,000  -32%",
                    style: TextStyle(decoration: TextDecoration.lineThrough),
                  ),
                  SizedBox(height: 10),
                  Text("EMI from ₹1,792/month (6 months)", style: TextStyle(color: Colors.grey[600])),
                  SizedBox(height: 20),
                  Divider(),
                  Text("Delivery to: Mayavan, 642206", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Delivery by 10 dec, Saturday"),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Icon(Icons.support),
                          Text("7 Days Support"),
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
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {

                },
                child: Text("Pay with EMI"),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {

                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: Text("Buy Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}