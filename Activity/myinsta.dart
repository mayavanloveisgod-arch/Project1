import 'package:flutter/material.dart';

class Collage extends StatefulWidget {
  const Collage({super.key});

  @override
  State<Collage> createState() => _CollageState();
}

class _CollageState extends State<Collage> {


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // two tabs
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "spark.x_fly",
            style: TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.white60,
          elevation: 1,
          actions: [
            Icon(Icons.add_box_outlined, color: Colors.black),
            SizedBox(width: 16),
            Icon(Icons.menu, color: Colors.black),
            SizedBox(width: 16),
          ],
        ),
        body: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 75,
                    width: 75,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      image: DecorationImage(
                          image: AssetImage("assets/img_24.png"),
                          fit: BoxFit.fill),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      Text("2"),
                      Text("posts"),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    children: [
                      Text("150k"),
                      Text("followers"),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text("500"),
                      Text("following"),
                    ],
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("KAALA", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("Be kind"),
                    ],
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                      onPressed: () {}, child: Text("Edit Profile")),
                  ElevatedButton(
                      onPressed: () {}, child: Text("Share profile")),ElevatedButton(onPressed: (){

                  }, child:Icon(Icons.person_add) )
                 // Icon(Icons.person_add, size: 25),
                ],
              ),
            ),
            Row(
              children: [
                Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                      border: Border.all(),
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage("assets/img_23.png"),
                          fit: BoxFit.fill)),
                ),
                SizedBox(width: 8),
                Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                      border: Border.all(),
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage("assets/img_23.png"),
                          fit: BoxFit.fill)),
                ),
                SizedBox(width: 8),
                Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                      border: Border.all(),
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage("assets/img_23.png"),
                          fit: BoxFit.fill)),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.add),
                  ),
                ),
              ],
            ),
            TabBar(tabs: [
              Tab(icon: Icon(Icons.grid_on)),
              Tab(icon: Icon(Icons.video_call_outlined)),
            ]),
            Expanded(
              child: TabBarView(children: [
                GridView.builder(
                  padding: EdgeInsets.all(4),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4),
                  itemCount: img.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(img[index]), fit: BoxFit.cover)),
                    );
                  },
                ),
                GridView.builder(
                  padding: EdgeInsets.all(4),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4),
                  itemCount: video.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(video[index]), fit: BoxFit.cover)),
                    );
                  },
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
final List<String> img = [
  "assets/img_23.png",
  "assets/img_23.png",
  "assets/img_23.png",
  "assets/img_12.png",
  "assets/img_13.png",
  "assets/img_12.png",
];

final List<String> video = [
  "assets/img_23.png",
  "assets/img_24.png",
  "assets/img_23.png",
  "assets/img_24.png",
];

