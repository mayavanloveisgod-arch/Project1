import 'package:flutter/material.dart';


class burger extends StatefulWidget {
  const burger({super.key});

  @override
  State<burger> createState() => _burgerState();
}

class _burgerState extends State<burger> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 200,
            width: 400,
            decoration: BoxDecoration(
              border: Border.all(),
              image: DecorationImage(image: AssetImage("assets/img_21.png")),
              borderRadius: BorderRadius.circular(5),
            ),
          )
        ],
      ),
    );
  }
}
