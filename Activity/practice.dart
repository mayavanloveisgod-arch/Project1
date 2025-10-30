import 'package:flutter/material.dart';
import 'package:spark/myinsta.dart';


class practice extends StatefulWidget {
  const practice({super.key});

  @override
  State<practice> createState() => _practiceState();
}

class _practiceState extends State<practice> {

  int _index=0;

  final screen = [
    Collage(),


  ];

  get ontap => null;
  void tap (a)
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
          currentIndex: _index,
          onTap: ontap,
          items: [
            BottomNavigationBarItem(
                icon:Icon(Icons.home,color: Colors.black,),
                label:"home",
            ),

          ]

      ),
    );
  }
}
