//import 'package:first/ben%20new%201.dart';
//import 'package:first/beneli.dart';
import 'package:flutter/material.dart';
import 'package:spark/login.dart';




class obito extends StatefulWidget {
  const obito({super.key});

  @override
  State<obito> createState() => _obitoState();
}

class _obitoState extends State<obito> {

  @override


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
        ),
        title: Text("Menu"),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.home),
          ),
        ],
      ),
      body:Column(
        children: [
          Card(
            elevation: 9,
            child: ListTile(

              leading: Icon(Icons.person),
              title: Text("Attendance report"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.mail),
              title: Text("mail"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.search),
              title: Text("search"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.numbers),
              title: Text("number"),
            ),
          ),
          ElevatedButton(onPressed: (){
            Navigator.push(
                context,MaterialPageRoute(builder: (context)=>sigma()));
          }, child: Text("LOGOUT"))


        ],
      ),
    );
  }
}