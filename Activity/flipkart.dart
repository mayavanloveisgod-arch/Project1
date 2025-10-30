import 'package:flutter/material.dart';


class flipkart extends StatefulWidget {
  const flipkart({super.key});

  @override
  State<flipkart> createState() => _flipkartState();
}

class _flipkartState extends State<flipkart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Flipkart"),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.trolley),
          ),

        ],
      ),
    );
  }
}
