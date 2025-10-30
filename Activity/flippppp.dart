import 'package:flutter/material.dart';

class dummy extends StatefulWidget {
  const dummy({super.key});

  @override
  State<dummy> createState() => _dummyState();
}

class _dummyState extends State<dummy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        title: TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search_rounded),
            hintText: "search",
            helperStyle: TextStyle(color: Colors.white60),
            fillColor:Colors.white60,

          ),
        ),
      ),
    );
  }
}
