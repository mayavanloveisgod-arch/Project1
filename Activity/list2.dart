import 'package:flutter/material.dart';

class LIST extends StatefulWidget {
  const LIST({super.key});

  @override
  State<LIST> createState() => _LISTState();
}

class _LISTState extends State<LIST> {

  TextEditingController ctrl = TextEditingController();
  TextEditingController ctrl1 = TextEditingController();
  List a =[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl,
                decoration: InputDecoration(
                    border: OutlineInputBorder()
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                setState(() {
                  a.add(ctrl.text);
                });
              }, child: Text("search")),
            ),
            SizedBox(
              height: 500,
              child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: a.length,
                  itemBuilder: (BuildContext context,int index){
                    return Container(
                      height: 40,
                      color: Colors.black,
                      child: InkWell(
                        child: Text(a[index],style: TextStyle(color: Colors.white,fontSize: 15),),
                      ),
                    );
                  }),
            )
          ],
        )
    );
  }
}