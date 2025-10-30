import 'package:flutter/material.dart';

class wethar extends StatefulWidget {
  const wethar({super.key});

  @override
  State<wethar> createState() => _wetharState();
}

class _wetharState extends State<wethar> {

TextEditingController ctrl =TextEditingController();
String city = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       leading: Icon(Icons.arrow_back),
        title: Text("Wethar app",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
        actions: [
          Icon(Icons.settings),
        ],
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/img.png",),fit: BoxFit.fill)
        ),child:Column(
        children: [
          SizedBox(height: 50,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: ctrl,
              decoration: InputDecoration(
                hintText: "Search your city",
                border: OutlineInputBorder(),
              ),
            ),
          ),Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){

            }, child: Text("Enter")),
          )
        ],
      ),
      ),
    );
  }
}


class apk {
  String? cod;
  String? message;

  apk({this.cod, this.message});

  apk.fromJson(Map<String, dynamic> json) {
    cod = json['cod'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cod'] = this.cod;
    data['message'] = this.message;
    return data;
  }
}
