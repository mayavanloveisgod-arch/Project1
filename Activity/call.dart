import 'package:flutter/material.dart';

class Call extends StatefulWidget {
  const Call({super.key});

  @override
  State<Call> createState() => _CallState();
}

class _CallState extends State<Call> {
  TextEditingController ctrl1 = TextEditingController();
  TextEditingController ctrl2 = TextEditingController();

  double _gst = 0.0;
  double _total = 0.0;
  double _price = 0.0;

  void exclusive() {
    final price = double.tryParse(ctrl1.text) ?? 0.0;
    final gst = double.tryParse(ctrl2.text) ?? 0.0;
    setState(() {
      _gst = (price * gst) / 100;
      _total = price + _gst;
      _price = price;
    });
  }

  void inclusive() {
    final price = double.tryParse(ctrl1.text) ?? 0.0;
    final gst = double.tryParse(ctrl2.text) ?? 0.0;
    setState(() {
      _price = price * 100 / (100 + gst);
      _gst = price - _price;
      _total = price;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,

        leading: Icon(Icons.arrow_back_ios),
        title: Text(
          "GST CALCULATOR",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              Icons.search_rounded,
              size: 30,
            ),
          )
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 50),
          Center(
            child: Container(
              height: 400,
              width: 320,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.cyanAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  TextFormField(
                    controller: ctrl1,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Bill amount",
                      suffixIcon: Padding(
                        padding:  EdgeInsets.all(8.0),

                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: ctrl2,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "GST",
                      suffixIcon: Padding(
                        padding:  EdgeInsets.all(8.0),
                        child:
                        Text(
                          "%",
                          style: TextStyle(
                              color: Colors.black, fontSize: 20),
                        ),
                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        onPressed: exclusive,
                        child: Text("Exclusive"),
                      ),
                      ElevatedButton(
                        onPressed: inclusive,
                        child: Text("Inclusive"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text("GST: ₹${_gst.toStringAsFixed(2)}"),
                  Text("Price: ₹${_price.toStringAsFixed(2)}"),
                  Text("Total: ₹${_total.toStringAsFixed(2)}"),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
