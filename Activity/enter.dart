import 'dart:convert';

import 'package:flutter/material.dart';



class enter extends StatefulWidget {
  const enter({super.key});

  @override
  State<enter> createState() => _enterState();
}

class _enterState extends State<enter> {

  TextEditingController ctrl =TextEditingController();
  String val1 ="",val2 ="",optr ="";
  bool clk = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          children: [
            TextFormField(controller: ctrl,),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: (){
                  if(clk)
                  {
                    val2 ="1";
                    ctrl.text=val2;
                  }else
                    {
                      val1 ="1";
                      ctrl.text=val1;
                    }
                }, child:Text("1"), ),
                ElevatedButton(onPressed: (){
                  if(clk)
                  {
                    val2 ="2";
                    ctrl.text=val2;
                  }else
                  {
                    val1 ="2";
                    ctrl.text=val1;
                  }
                }, child:Text("2"), ),
                ElevatedButton(onPressed: (){
                  if(clk)
                  {
                    val2 ="+";
                    ctrl.text=val2;
                  }else
                  {
                    val1 ="+";
                    ctrl.text=val1;
                  }
                }, child:Text("+"), ),
                ElevatedButton(onPressed: (){
                  if(clk)
                  {
                    val2 ="=";
                    ctrl.text=val2;
                  }else
                  {
                    val1 ="=";
                    ctrl.text=val1;
                  }
                }, child:Text("="),),
              ],
            )
          ],
        ),
    );
  }
}
