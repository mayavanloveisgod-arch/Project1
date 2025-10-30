import 'package:flutter/material.dart';
import 'package:spark/videopage.dart';

class netfront extends StatefulWidget {
  const netfront({super.key});

  @override
  State<netfront> createState() => _netfrontState();
}

class _netfrontState extends State<netfront> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext,bool){
          return [
            SliverAppBar(
              title: Text("Home",style: TextStyle(fontSize: 30,color: Colors.white),),
              backgroundColor: Colors.black,
              expandedHeight: 200,
              leading: Padding(
                padding:  EdgeInsets.all(8.0),
                child: Image(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMW0O3KeWnJfkJU1pDnaEiEbOKnklQQ1foTA&s")),
              ),
              actions: [
                Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: Icon(Icons.download,size: 25,color: Colors.white,),
                ),
                Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: Icon(Icons.search,size: 25,color: Colors.white,),
                )
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(),
                  child: Row(
                    children: [
                      Padding(
                        padding:  EdgeInsets.all(8.0),
                        child: Container(
                          height: 30,
                          width: 70,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Colors.white
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(child: Text("Games",style: TextStyle(color: Colors.white))),
                        ),
                      ),
                      Padding(
                        padding:  EdgeInsets.all(8.0),
                        child: Container(
                          height: 30,
                          width: 70,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Colors.white
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(child: Text("TV Shows",style: TextStyle(color: Colors.white),)),
                        ),
                      ),
                      Padding(
                        padding:  EdgeInsets.all(8.0),
                        child: Container(
                          height: 30,
                          width: 90,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Colors.white
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(child: Text("Movies",style: TextStyle(color: Colors.white))),
                        ),
                      ), Padding(
                        padding:  EdgeInsets.all(8.0),
                        child: Container(
                          height: 30,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Colors.white
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Center(child: Text("Categories",style: TextStyle(color: Colors.white),)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ];
        },
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 500,
                width: 300,
                decoration: BoxDecoration(
                    image: DecorationImage(image: NetworkImage("https://m.media-amazon.com/images/S/pv-target-images/c93330e8ea31247d565cb78ed20369d0bd0f8ac77cc3fdcb617dd67d63c362b4.jpg"),
                        fit: BoxFit.fill)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [Container(
                    height: 40,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(
                      child: Row(
                        children: [
                          Icon(Icons.play_arrow,size: 30,),
                         ElevatedButton(onPressed: (){
                           Navigator.push(context,MaterialPageRoute(builder: (context)=>vidcam()));
                         }, child:Text("play"),)
                        ],
                      ),
                    ),
                  ),
                    Container(
                      height: 40,
                      width: 120,
                      decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(5)
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            Icon(Icons.add,size: 30,color: Colors.white,),
                            Text("My List",style: TextStyle(fontSize: 20,color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding:  EdgeInsets.only(right: 200.0),
                child: Text("Your Next Watch",style: TextStyle(fontSize: 20,color: Colors.white,fontWeight: FontWeight.bold),),
              ),
              SizedBox(
                height: 180,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      elevation: 10,
                      child: Container(
                        height: 172,
                        width: 110,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          image: DecorationImage(image: AssetImage("assets/img_33.png"), fit: BoxFit.fill),
                        ),
                      ),
                    );

                  },
                ),
              ),
              SizedBox(height: 15,),
              Row(
                children: [
                  Padding(
                    padding:  EdgeInsets.all(8.0),
                    child: Icon(Icons.thumb_up,color: Colors.white,),
                  ),
                  Text("We Think You'll Love These",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
                ],
              ),
              SizedBox(
                height: 180,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (BuildContext contex,int index){
                      return Card(
                        elevation: 10,
                        child: Container(
                          height: 170,
                          width: 110,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(image: AssetImage("assets/img_34.png"),fit:BoxFit.fill)
                          ),
                        ),
                      );
                    }
                ),
              ),
              SizedBox(height: 10,),
              Padding(
                padding:  EdgeInsets.only(right: 250.0),
                child: Text("Characters",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: Colors.white),),
              ),
              SizedBox(
                height: 210,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (BuildContext contex,int index){
                      return Padding(
                        padding:  EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Container(
                              height: 150,
                              width: 110,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(60),
                                  image: DecorationImage(image: AssetImage("assets/img_35.png"),fit:BoxFit.fill)
                              ),
                            ),
                            Text("Jurassic World \nCamp Cretaceous",style: TextStyle(color: Colors.white),)
                          ],
                        ),
                      );
                    }
                ),
              ),
              Padding(
                padding:  EdgeInsets.only(right: 220.0),
                child: Text("Only On Netflix",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
              ),
              SizedBox(
                height: 300,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (BuildContext contex,int index){
                      return Card(
                        elevation: 10,
                        child: Container(
                          height: 230,
                          width: 150,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(image: AssetImage("assets/img_36.png"),fit:BoxFit.fill)
                          ),
                        ),
                      );
                    }
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}