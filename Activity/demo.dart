import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class demo extends StatefulWidget {
  const demo({super.key});

  @override
  State<demo> createState() => _demoState();
}

class _demoState extends State<demo> {

  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  late FlickManager flickManager;

  void inistate(){
    super.initState();
    flickManager = FlickManager(
      videoPlayerController:
        VideoPlayerController.networkUrl(Uri.parse("https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"))
    );


  }


  @override
  Widget build(BuildContext context) {
    return Scaffold (
     appBar: AppBar(
       leading: Padding(
         padding: const EdgeInsets.all(8.0),
         child: Icon(Icons.arrow_back,color: Colors.white,),
       ),
       backgroundColor: Colors.black,
       actions: [
         Padding(
           padding: const EdgeInsets.all(8.0),
           child: Icon(Icons.search),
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
                  flickManager:flickManager, ),
            ),SizedBox(height: 40,),
            Row(
              children: [
                Container(
                  height: 30,
                  width: 20,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/img_36.png"))
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
