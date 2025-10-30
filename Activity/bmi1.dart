import 'package:flutter/material.dart';
import 'package:spark/dummy%20cal.dart';


class surya extends StatefulWidget {
  const surya({super.key});

  @override
  State<surya> createState() => _suryaState();
}

class _suryaState extends State<surya> {
  TextEditingController ctrlh=TextEditingController();
  TextEditingController ctrlw=TextEditingController();


  double _Bmi = 0.0;
  String _bmistatus = "";

  ok() {
    final height = double.tryParse(ctrlh.text) ?? 0.0;
    final weight= double.tryParse(ctrlw.text) ?? 0.0;


    if (weight > 0 && height > 0) {
      setState(() {
        _Bmi = weight / ((height / 100) * (height / 100));
        _bmistatus = _viewStatus(_Bmi);
      });
    }
  }
  String _viewStatus(double Bmi){
    if(Bmi<18.5)
      return"UnderWeight";
    else if(Bmi<24.9)
      return "Normal";
    else if (Bmi <29.9)
      return "Overweight";

    else return "obses";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        leading: Icon(Icons.arrow_back_ios_new),
        title: Text("BMI CALCULATER ",style: TextStyle(fontWeight: FontWeight.bold),),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        children: [SizedBox(height: 100,),
          Center(
            child: Container(
              height: 300,
              width: 350,
              decoration: BoxDecoration(
                  color: Colors.cyan,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [SizedBox(height: 20,),
                      TextFormField(
                        controller: ctrlh,
                        decoration: InputDecoration(
                          hintText: "Enter the height",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 20,),
                      TextFormField(
                        controller: ctrlw,
                        decoration: InputDecoration(
                            hintText: "Enter the Weight",
                            border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),

              ),
            ),
          ),Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){
                  ok();
                },
                    child: Text("ENTER")),
              )
            ],
          ),
          SizedBox(height: 5,),
          Text("BMI: ${_Bmi.toStringAsFixed(2)}"),
          SizedBox(height: 5,),
          Text("Category: $_bmistatus"),
        ],
      ),
    );
  }
}
