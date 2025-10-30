
import 'package:api/Taskk.dart';
import 'package:api/wetharapi.dart';
import 'package:flutter/material.dart';

import 'LibraryTask.dart';
import 'ListApi/ListApiTask_1.dart';
import 'PostMethod/Example1.dart';
import 'ProjectScreen.dart';
import 'crud.dart';
import 'evetaskApi.dart';
import 'library.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),debugShowCheckedModeBanner: false,
      home: Moving(),

    );
  }
}


