import 'package:flutter/material.dart';
import 'package:spark/dummy%20cal.dart';
import 'package:spark/listdata.dart';


class here extends StatefulWidget {
  const here({super.key});

  @override
  State<here> createState() => _hereState();
}

class _hereState extends State<here> {
  TextEditingController ctrl = TextEditingController();
  TextEditingController ctrl1 = TextEditingController();

  List a= [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: ctrl,
                  decoration: InputDecoration(
                    hintText: "search",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),ElevatedButton(onPressed: (){
                setState(() {
                  a.add(ctrl.text);
                });
              }, child:Text("ENTER") ),
            ],
          ),

        ],
      ),
    );
  }
}
