import 'package:flutter/material.dart';
import 'package:spark/netflixfront.dart';
import 'package:spark/nextpage.dart';
import 'package:spark/project.dart';
import 'package:spark/splase.dart';
import 'package:spark/v2.dart';
import 'package:spark/videopage.dart';


import 'WHATSAPP.dart';
import 'chat2.dart';
import 'chatpage.dart';
import 'demo.dart';
import 'demos.dart';
import 'discription.dart';
import 'ecom 2.dart';
import 'ecomers.dart';
import 'finish.dart';
import 'listdata.dart';

void main()
{
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:eecom(),
    );
  }
}

