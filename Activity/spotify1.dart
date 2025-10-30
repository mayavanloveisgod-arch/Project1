import 'package:flutter/material.dart';

class spot extends StatefulWidget {
  const spot({super.key});

  @override
  State<spot> createState() => _spotState();
}
class _spotState extends State<spot> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: NestedScrollView(
          headerSliverBuilder: (BuildContext,bool)
          {
            return [
              SliverAppBar(
                leading: Icon(Icons.arrow_back),
                
                pinned: true,
                backgroundColor: Colors.white,
                expandedHeight: 550,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(" ANI TRACKS"),
                  background: Container(
                    decoration:  BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green,
                          Colors.black,
                        ],
                        stops: [0.0,1.0],
                        begin: FractionalOffset.topCenter,
                        end: FractionalOffset.bottomCenter,
                        tileMode: TileMode.repeated,
                      ),
                    ),
                    child: FlexibleSpaceBar(
                      background: Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                  height: 40,
                                  width: 250,
                                  child: TextFormField(
                                    decoration: InputDecoration(
                                      prefixIcon: Icon(Icons.search,color: Colors.white,),
                                      hintText: "Find in Playlist",
                                      hintStyle: TextStyle(color: Colors.white),
                                      filled: true,
                                      fillColor: Colors.grey,
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide.none,

                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                height: 40,
                                width: 70,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                        color: Colors.grey
                                    ),
                                    color: Colors.grey
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(child: Text("Sort",style: TextStyle(fontSize: 15,color: Colors.white),)),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            height: 200,
                            width: 150,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage("assets/img_4.png"),fit: BoxFit.fill,),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("anirudh ravichandhran",style: TextStyle(fontSize: 15, color: Colors.grey),),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("assets/img_2.png"),
                                      fit: BoxFit.fill,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),

                              RichText(
                                text: TextSpan(
                                    text: "pin",
                                    style: TextStyle(
                                      fontSize: 17,fontWeight:FontWeight.bold,
                                      color: Colors.pink,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: " spark",
                                        style: TextStyle(
                                          fontSize: 17,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ]
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: RichText(
                              text: TextSpan(
                                  text: "Album",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                  children: [
                                    TextSpan(
                                        text: "   03/08/2025",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        )
                                    ),
                                  ]
                              ),
                            ),
                          ),
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text("  i hate you . 3h 49min", style: TextStyle(color: Colors.white),)),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 40,
                                        width: 30,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(image: AssetImage("assets/img_3.png"),fit: BoxFit.fill),
                                          border: Border.all(color: Colors.white),
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(Icons.add_circle_outline, color: Colors.grey,size: 30,),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(Icons.arrow_circle_down_outlined,color: Colors.grey,size: 30,),
                                    ),
                                    Icon(Icons.more_vert,color: Colors.grey,size: 30,),

                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.shuffle_rounded,color: Colors.green,size: 30,),
                                    Icon(Icons.play_circle,color: Colors.green,size: 30,),
                                  ],
                                )

                              ]
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ];
          },
          body: SingleChildScrollView(
            child: Column(

              children: [
                SizedBox(
                  height: 4000,
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    scrollDirection: Axis.vertical,
                    itemCount: 60,
                    itemBuilder: (BuildContext context, int index) {
                      return ListTile(
                        leading: Image(image: AssetImage("assets/img_3.png"),height: 50,width: 50,),
                        title: Text("marana mass"),
                        subtitle: Text("petta ,parack"),
                        trailing: Icon(Icons.more_vert),
                      );

                    },
                  ),
                ),
              ],
            ),
          )
      ),




    );
  }
}