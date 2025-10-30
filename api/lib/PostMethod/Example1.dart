import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class PostApiExample extends StatefulWidget {
  const PostApiExample({super.key});

  @override
  State<PostApiExample> createState() => _PostApiExampleState();
}

class _PostApiExampleState extends State<PostApiExample> {
  Map<String,dynamic> responseBody={};

  TextEditingController name=TextEditingController();
  TextEditingController rollno=TextEditingController();
  TextEditingController dept=TextEditingController();
  TextEditingController year=TextEditingController();
  TextEditingController gender=TextEditingController();
  void addStudent() async{
    try {
      var response = await http.post(
          Uri.parse("http://92.205.109.210:8051/api/create"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(
            {

              "name": name.text,
              "rollno": rollno.text,
              "year": year.text,
              "department": dept.text,
              "gender": gender.text,
              "__v": 0
            },
          )

      );
      if(response.statusCode==201){
         responseBody=jsonDecode(response.body);
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(responseBody["message"])));
      }
      else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to add data")));
        throw Exception("failed to add data");
      }
    }
    catch(e){
        throw Exception(e);
    }
    name.clear();
    rollno.clear();
    year.clear();
    gender.clear();
    dept.clear();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PostApi Example"),
      ),
      body: Column(
        children: [
          TextFormField(
            controller: name,
            decoration: InputDecoration(
              hintText: "Name",
            ),
          ),
          TextFormField(
            controller: rollno,
            decoration: InputDecoration(
                hintText: "Rollno"
            ),
          ),
          TextFormField(
            controller: year,
            decoration: InputDecoration(
                hintText: "Year"
            ),
          ),
          TextFormField(
            controller: dept,
            decoration: InputDecoration(
                hintText: "Department"
            ),
          ),
          TextFormField(
            controller: gender,
            decoration: InputDecoration(
                hintText: "Gender"
            ),
          ),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){
            addStudent();
          }, child: Text("Add Student"))
        ],
      ),
    );
  }
}
