import 'package:flutter/material.dart';
import 'package:dio/dio.dart';


class Viewcllg extends StatefulWidget {
  String CollegeName;
  String location;
  int index;
   Viewcllg({super.key ,required this.CollegeName,required this.location,required this.index});

  @override
  State<Viewcllg> createState() => _ViewcllgState();
}

class _ViewcllgState extends State<Viewcllg> {


  Future<void> Del() async
  {



    Response response = await Dio().
    delete("https://spark-ac6e1-default-rtdb.firebaseio.com/findit/${widget.index}.json");


    Navigator.pop(context,'asd');

    setState(() {

    });

  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("College Details"),
        
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.CollegeName),
          Text(widget.location),
          
          OutlinedButton(onPressed: Del, child: Text("Delete "))
        ],
      ),
    );
  }
}
