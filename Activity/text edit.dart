import 'package:flutter/material.dart';


class text extends StatefulWidget {
  const text({super.key});

  @override
  State<text> createState() => _textState();
}

class _textState extends State<text> {
  TextEditingController spark = TextEditingController();

  List a = [];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50,),
            TextFormField(
              controller: spark,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                setState(() {
                  a.add(spark.text);
                  spark.clear();
                });
              }, child:Text("1") ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                setState(() {
                  a.add(spark.text);
                  spark.clear();
                });
              }, child:Text("2") ),
            ),Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                setState(() {
                  a.add(spark.text);
                  spark.clear();
                });
              }, child:Text("3") ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                setState(() {
                  a.add(spark.text);
                  spark.clear();
                });
              }, child:Text("4") ),
            )
          ],
        ),
      ),
    );
  }
}
