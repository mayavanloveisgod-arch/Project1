import 'package:flutter/material.dart';
import 'package:spark/gstcalculater.dart';
class list extends StatefulWidget {
  const list({super.key});

  @override
  State<list> createState() => _listState();
}

class _listState extends State<list> {
  TextEditingController ctrl= TextEditingController();
  TextEditingController ctrl1= TextEditingController();


  List a =[];





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: ctrl,
              decoration: InputDecoration(
                hintText: "search",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(onPressed: (){
            setState(() {
              a.add(ctrl.text);
            });
            
          }, child:Text("ENTER") ),
          SizedBox(height: 500,
          child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: a.length,
              itemBuilder:(BuildContext context,int index){
                return Container(
                height: 30,
                color: Colors.black,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        child: Text(a[index],style: TextStyle(color: Colors.white,fontSize: 15),),
                      ),
                      InkWell(
                        onTap: (){
                          setState(() {
                            a.removeAt(index);
                          });
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>second(data:a[index])));
                        },child: Icon(Icons.delete,color: Colors.white60,),
                      ),
                      InkWell(
                        onTap: (){
                          showDialog(context: context, builder: (context)
                              {
                                return AboutDialog(
                                  children: [
                                    TextFormField(controller: ctrl1,),
                                    OutlinedButton(onPressed: (){
                                      setState(() {
                                        a[index]=ctrl1.text;
                                        Navigator.pop(context);
                                      });
                                    }, child: Text("update")
                                    )
                                  ],
                                );
                              }
                          );
                        },child: Icon(Icons.edit,color: Colors.white60,),
                      )
                    ],
                  ),
                );
              }
            )
          ),
        ],
      ),
    );
  }
}


class second extends StatefulWidget {
  String data;
   second({super.key,required this.data});

  @override
  State<second> createState() => _secondState();
}

class _secondState extends State<second> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("${widget.data}"),
    );
  }
}
