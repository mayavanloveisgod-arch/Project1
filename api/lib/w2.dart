import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;


class weather extends StatefulWidget {
  const weather({super.key});

  @override
  State<weather> createState() => _weatherState();
}

class _weatherState extends State<weather> {
  TextEditingController result = TextEditingController();
  String city = "";

  Future<dynamic> fetchdata() async {
    print("Fetching weather for city: $city"); // Debug
    var res = await http.get(Uri.parse(
        "https://api.openweathermap.org/data/2.5/weather?q=${city}&appid=549e48d31cd018af53dab7738843411e&units=metric"));

    print("Status code: ${res.statusCode}"); // Debug
    print("Response body: ${res.body}"); // Debug

    if (res.statusCode == 200) {
      var data = jsonDecode(res.body);
      print("Decoded data: $data"); // Debug
      return data;
    } else {
      print("Error fetching data");
      return null;
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/weather.jpg"),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 30),
            TextFormField(
              controller: result,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.black.withOpacity(0.3),
                  labelText: "Enter Your City",
                  labelStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white)
                  )
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  city = result.text;
                });
              },
              child: Text("Result"),
            ),
            if (city.isNotEmpty)
              FutureBuilder(
                future: fetchdata(),
                builder: (BuildContext context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text("Error loading data");
                  } else if (snapshot.hasData) {
                    var datas = snapshot.data;
                    return Column(
                      children: [
                        SizedBox(height: 220,),
                        Container(
                          height: 250,
                          width: 300,
                          child: Column(
                            children: [
                              Text("City : ${datas["name"]}",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.black),),
                              Text("${datas["main"]["temp"]} °C",style: TextStyle(fontSize: 20,color: Colors.black),),
                              Text("Weather: ${datas["weather"][0]["description"]}",style: TextStyle(fontSize: 19,color: Colors.black),),
                              Text("Wind-Speed: ${datas["wind"]["speed"]} m/s",style: TextStyle(fontSize: 19,color: Colors.black ),),
                            ],
                          ),
                        )
                      ],
                    );
                  } else {
                    return Text(
                      "Please enter a correct city name",
                      style: TextStyle(color: Colors.white),



                    );
                  }
                },
              )
          ],
        ),
      ),
    );
  }
}