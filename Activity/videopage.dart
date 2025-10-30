import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class vidcam extends StatefulWidget {
  const vidcam({super.key});

  @override
  State<vidcam> createState() => _vidcamState();
}

class _vidcamState extends State<vidcam> {


  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  late FlickManager flickManager;

  void initState() {
    super.initState();
    flickManager = FlickManager(
        videoPlayerController:
        VideoPlayerController.networkUrl(Uri.parse("https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"),)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back,color: Colors.white,),
        backgroundColor: Colors.black,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.download,color: Colors.white,),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.search,color: Colors.white,),
          ),
        ],
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 150,
              child: FlickVideoPlayer(
                  flickManager: flickManager
              ),
            ),
            SizedBox(height: 40,),
            Row(
              children: [
                Container(
                  height: 30,
                  width: 20,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/net.png"),fit: BoxFit.fill)
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("SERIES",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.grey[600]),),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 80.0),
              child: Text("Mighty Little Bheem:\nFestival of Colors",style: TextStyle(
                  fontWeight: FontWeight.bold,color: Colors.white,fontSize: 30
              ),),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("2020",style: TextStyle(color: Colors.grey[700]),),
                ),
                Container(
                  height: 18,
                  width: 18,
                  decoration: BoxDecoration(
                    color: Colors.grey[700],
                  ),
                  child: Center(child: Text("U")),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("3 Episodes",style: TextStyle(color: Colors.grey[700]),),
                ),
                Icon(Icons.hd_outlined,color: Colors.grey[700],),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.add_task,color: Colors.grey[700],),
                ),
                Icon(Icons.mark_unread_chat_alt_outlined,color: Colors.grey[700],),

              ],
            ),
            Column(
              children: [
                Container(
                  height: 40,
                  width: 330,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.white,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow),
                      Text("Play",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
                    ],
                  ),
                ),
                SizedBox(height: 10,),
                Container(
                  height: 40,
                  width: 330,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.grey[800],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.download,color: Colors.white,),
                      Text("Download E1",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)
                    ],
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("From surprising stage performances to "
                  "spraying colors with friends, join baby Bheem "
                  "for all his Holi hijinks during the special spring "
                  "festival.",style: TextStyle(color: Colors.white54),),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Icon(Icons.add,color: Colors.white54,),
                    Text("My List",style: TextStyle(color: Colors.white54),)
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.thumb_up,color: Colors.white54,),
                    Text("Rate",style: TextStyle(color: Colors.white54),)
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.download,color: Colors.white54,),
                    Text("Download\n3Episodes",style: TextStyle(color: Colors.white54),)
                  ],
                ),
              ],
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
    );
  }
}