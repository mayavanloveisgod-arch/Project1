import 'package:flutter/material.dart';
import 'package:dio/dio.dart';


class Addcllg extends StatefulWidget {
  int index;
  Addcllg({super.key,required this.index});

  @override
  State<Addcllg> createState() => _AddcllgState();
}

class _AddcllgState extends State<Addcllg> {


  TextEditingController CollegeN = TextEditingController();
  TextEditingController  loc = TextEditingController();

  AddCl() async
  {

    Map<String,dynamic> data = {
        "CollegeNmae":CollegeN.text,
        "location":loc.text
    };

    Response response = await Dio().
    patch("https://spark-ac6e1-default-rtdb.firebaseio.com/findit/${widget.index}.json",
        data: data);


    Navigator.pop(context,'asd');

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create College Details"),),
      body: Column(
        children: [
          TextFormField(controller: CollegeN,),
          TextFormField(controller: loc,),
          OutlinedButton(onPressed: AddCl, child: Text("Create")),
        ],
      ),
    );
  }
}
