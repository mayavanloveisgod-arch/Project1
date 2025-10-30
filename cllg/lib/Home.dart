import 'package:cllg/AddCllg.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import 'ViewCllg.dart';



class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  
  List CList = [];

  bool IsLoading =  false;

  bool IsError =  false;



 Future<void> get() async
  {
    setState(() {
      IsLoading =  true;
    });

  try
      {
        Response response = await Dio().
        get("https://spark-ac6e1-default-rtdb.firebaseio.com/findit.json");

        CList = response.data;

        IsLoading =  false;

        IsError =  false;
        setState(() {

        });
      }catch(e)
    {
      IsLoading =  false;
      IsError =  true;
      setState(() {

      });
      //ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
  }



  @override
  void initState() {
    get();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          //OutlinedButton(onPressed: get, child: Text("refresh"))
        ],
      ),
      body: RefreshIndicator(

        onRefresh: get,
        child: IsLoading ? LinearProgressIndicator() :

        IsError ? Text("Error Url") : ListView.builder(
          itemCount: CList.length,
            itemBuilder: (BuildContext,index)
                {
                  return ListTile(
                    onTap: ()
                    {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                          Viewcllg(
                            index: index,
                            CollegeName: CList[index]["CollegeNmae"],
                            location:CList[index]['location'],

                      )));
                    },
                    title: Text(CList[index]["CollegeNmae"]),
                    subtitle: Text(CList[index]['location']),
                  );
                }
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Addcllg(
              index: CList.length
          ))).then((value){
            if(value=='asd')
              {
                get();
              }
          });
        },
        child: Text("Add College"),
        
      ),
    );
  }
}
