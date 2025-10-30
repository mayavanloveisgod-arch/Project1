import 'package:flutter/material.dart';

class movirticket extends StatefulWidget {
  const movirticket({super.key});

  @override
  State<movirticket> createState() => _movirticketState();
}

class _movirticketState extends State<movirticket> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("book my show",style: TextStyle(color: Colors.black,fontSize: 20),),
          Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  hintText: "enter movie name",
                  icon: Icon(Icons.search_rounded),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          )
        ],
      ),

    );
  }
}
