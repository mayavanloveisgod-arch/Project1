
import 'package:flutter/material.dart';
import 'package:spark/bmi1.dart';
import 'package:spark/flipkartdes.dart';
import 'package:spark/flipkartfront.dart';
import 'package:spark/gstnew.dart';
import 'package:spark/login.dart';
import 'package:spark/logout.dart';
import 'package:spark/spotify1.dart';

import 'myinsta.dart';




class monster extends StatefulWidget {
  const monster({super.key});

  @override
  State<monster> createState() => _monsterState();
}

class _monsterState extends State<monster> {

  int _index =0;

  final screen = [

    flipfront(),

    ProductPage(),

    spot(),

    obito(),

    Collage(),

    surya(),

    coolie(),


  ];

  void tap(a)
  {
    setState(() {
      _index =a;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[_index],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items:[
          BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black,),label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.production_quantity_limits,color: Colors.black),label: "producs"),
          BottomNavigationBarItem(icon: Icon(Icons.music_note,color: Colors.black),label:"spotify"),
          BottomNavigationBarItem(icon: Icon(Icons.settings,color: Colors.black),label:"Settings"),
          BottomNavigationBarItem(icon: Icon(Icons.apple_sharp,color: Colors.black),label:"Instagram"),
          BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined,color: Colors.black),label:"BMI"),
          BottomNavigationBarItem(icon: Icon(Icons.calculate_sharp,color: Colors.black),label:"GST"),
        ],
        currentIndex: _index,
        onTap: tap,
      ),
    );
  }
}
