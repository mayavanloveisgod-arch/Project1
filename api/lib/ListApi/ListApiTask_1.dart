import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class JsonUsers extends StatefulWidget {
  const JsonUsers({super.key});

  @override
  State<JsonUsers> createState() => _JsonUsersState();
}

class _JsonUsersState extends State<JsonUsers> {
  List userList=[];
  Future<List<Users>> getUsers() async{
    try{
      var response=await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"));
      userList=jsonDecode(response.body);
      print(userList);
      if(response.statusCode==200){
        return userList.map((user)=>Users.fromJson(user)).toList();
      }
      else{
        throw Exception("Failed to load users");
      }
    }
    catch(e){
      throw Exception(e);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("JsonPlaceholder-Users"),
      ),
      body:FutureBuilder(future: getUsers(), builder:(BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }
        else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }
        else if(snapshot.hasData){
          return ListView.builder(
              itemCount:userList.length,
              itemBuilder: (BuildContext context,index){
                return Card(
                  color: Colors.grey,
                  child: Column(
                    children: [
                      Text(userList[index]["id"].toString()),
                      Text(userList[index]["name"]),
                      Text(userList[index]["email"]),
                      Text(userList[index]["address"]["street"]),
                      Text(userList[index]["address"]["zipcode"]),
                      Text(userList[index]["phone"]),
                      Text(userList[index]["company"]["name"]),
                    ],
                  ),
                );
              });
        }
        else{
          return Text("No data found");
        }
      })
    );
  }
}



class Users {
  int? id;
  String? name;
  String? username;
  String? email;
  Address? address;
  String? phone;
  String? website;
  Company? company;

  Users(
      {this.id,
        this.name,
        this.username,
        this.email,
        this.address,
        this.phone,
        this.website,
        this.company});

  Users.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    username = json['username'];
    email = json['email'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    phone = json['phone'];
    website = json['website'];
    company =
    json['company'] != null ? new Company.fromJson(json['company']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['username'] = this.username;
    data['email'] = this.email;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['phone'] = this.phone;
    data['website'] = this.website;
    if (this.company != null) {
      data['company'] = this.company!.toJson();
    }
    return data;
  }
}

class Address {
  String? street;
  String? suite;
  String? city;
  String? zipcode;
  Geo? geo;

  Address({this.street, this.suite, this.city, this.zipcode, this.geo});

  Address.fromJson(Map<String, dynamic> json) {
    street = json['street'];
    suite = json['suite'];
    city = json['city'];
    zipcode = json['zipcode'];
    geo = json['geo'] != null ? new Geo.fromJson(json['geo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['street'] = this.street;
    data['suite'] = this.suite;
    data['city'] = this.city;
    data['zipcode'] = this.zipcode;
    if (this.geo != null) {
      data['geo'] = this.geo!.toJson();
    }
    return data;
  }
}

class Geo {
  String? lat;
  String? lng;

  Geo({this.lat, this.lng});

  Geo.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    return data;
  }
}

class Company {
  String? name;
  String? catchPhrase;
  String? bs;

  Company({this.name, this.catchPhrase, this.bs});

  Company.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    catchPhrase = json['catchPhrase'];
    bs = json['bs'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['catchPhrase'] = this.catchPhrase;
    data['bs'] = this.bs;
    return data;
  }
}
