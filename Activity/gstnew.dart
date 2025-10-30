import 'package:flutter/material.dart';
import 'package:spark/dummy%20cal.dart';
import 'package:spark/gstcalculater.dart';


class coolie extends StatefulWidget {
  const coolie({super.key});

  @override
  State<coolie> createState() => _coolieState();
}

class _coolieState extends State<coolie> {
  TextEditingController ctrl1= TextEditingController();
  TextEditingController ctrl2= TextEditingController();
  double _gst =0.0;
  double _total =0.0;
  double _price =0.0;
  exclusive(){
    final price = double.tryParse(ctrl1.text)??0.0;
    final gst = double.tryParse(ctrl2.text)??0.0;
    setState(() {
      _gst = (price * gst)/100;
      _total = price+_gst;
    });
  }
  inclusive(){
    final price = double.tryParse(ctrl1.text)??0.0;
    final gst = double.tryParse(ctrl2.text)??0.0;
    setState(() {
      _gst = price * 100/(100 +gst);
      _price = price - _gst;
      _total = price;

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        title: Text("GST CALCULATER",style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.grey,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.settings),
          ),
        ],
      ),
      body: Column(
        children: [SizedBox(height: 110,),
          Center(
            child: Card(
              elevation: 10,
              child: Container(
                height: 350,
                width: 350,
                decoration: BoxDecoration(
                  color: Colors.cyan,
                ),child: Column(
                children: [
                  Column(
                    children: [SizedBox(height: 20,),
                      TextFormField(
                        controller: ctrl1,
                        decoration: InputDecoration(
                          hintText: "BILL AMOUNT",
                          border: OutlineInputBorder(),
                        ),
                      ),SizedBox(height: 20,),
                      TextFormField(
                        controller: ctrl2,
                        decoration: InputDecoration(
                          hintText: "GST",
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.percent),
                          ),

                          border: OutlineInputBorder(),
                        ),
                      )
                    ],
                  ),SizedBox(height: 80,),
                   Row(
                     children: [SizedBox(width: 50,),
                       ElevatedButton(onPressed: (){
                         exclusive();
                       }, child: Text("Exclusive"),
                       ),SizedBox(width: 50,),
                       ElevatedButton(onPressed: (){
                         inclusive();
                       }, child: Text("Inclusive"),
                       ),
                     ],
                   ),
                  Text("GST:${_gst.toStringAsFixed(2)}"),
                  Text("Total:${_total.toStringAsFixed(0)}")

                ],
              ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
