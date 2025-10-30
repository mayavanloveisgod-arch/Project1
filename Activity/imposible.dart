import 'package:flutter/material.dart';

class k20 extends StatefulWidget {
  const k20({super.key});

  @override
  State<k20> createState() => _k20State();
}

class _k20State extends State<k20> {

  TextEditingController ctrl = TextEditingController();

  String val1 ="",val2="",optr ="";

  bool clk = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextFormField(controller: ctrl,),
          SizedBox(height: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: (){


                if(clk)
                {
                  val2 = "1";
                  ctrl.text = val2;
                }else
                {
                  val1 = "1";
                  ctrl.text = val1;
                }

              }, child: Text("1")),
              ElevatedButton(onPressed: (){
                if(clk)
                {
                  val2 = "2";
                  ctrl.text = val2;
                }else
                {
                  val1 = "2";
                  ctrl.text = val1;
                }
              }, child: Text("2")),
              ElevatedButton(onPressed: (){
                ctrl.text = "+";
                optr = "+";
                clk =true;
              }, child: Text("+")),
              ElevatedButton(onPressed: (){

                if(optr =="+")
                {
                  int a = int.parse(val1);
                  int b = int.parse(val2);

                  int res = a + b;

                  ctrl.text = res.toString();


                }
              }, child: Text("="))
            ],
          )
        ],
      ),
    );
  }
}