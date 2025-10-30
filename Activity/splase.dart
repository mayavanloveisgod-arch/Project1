import 'package:flutter/material.dart';

import 'netflixfront.dart';

class edit extends StatefulWidget {
  const edit({super.key});

  @override
  State<edit> createState() => _editState();
}

class _editState extends State<edit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 400,
            decoration: BoxDecoration(

              color: Colors.black,
              image: DecorationImage(image:
              NetworkImage("https://encrypted-tbn0.gstatic.com/ima"
                  "ges?q=tbn:ANd9GcQePzUyaKKe6WYHF09bCLiP5E5lc4rp2ub_XQ&s"),
                fit: BoxFit.fill,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  spreadRadius: 5,
                  blurRadius: 100,
                  offset: Offset(0, 4),
                ),
              ],
            ),
          ),
          Container(
            height: 260,
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 80,
                  bottom: 40,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 70,
                                width: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(image:
                                  NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQF3JzczRZMMQ9goTZagc0VV2Y_asYwVLgqaA&s"),
                                  ),
                                ),
                              ),
                            ),
                            Text("Devil space",style: TextStyle(color: Colors.white),),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 70,
                                width: 80,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(),
                                    color: Colors.grey
                                ),
                                child: Center(child: Icon(Icons.add,size: 39,)),
                              ),
                            ),
                            Text("ADD",style: TextStyle(color: Colors.white),),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 70,
                                width: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(image:
                                      NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQF3JzczRZMMQ9goTZagc0VV2Y_asYwVLgqaA&s")
                                  ),
                                ),
                              ),
                            ),
                            Text("Kids",style: TextStyle(color: Colors.white),),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GestureDetector(
                                onTap: (){
                                  Navigator.push(context,MaterialPageRoute(builder: (context)=> netfront()));
                                },
                                child: Container(
                                  height: 70,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    image: DecorationImage(image:
                                   NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQF3JzczRZMMQ9goTZagc0VV2Y_asYwVLgqaA&s"),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Text("Surya",style: TextStyle(color: Colors.white),),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.black,
    );
  }
}