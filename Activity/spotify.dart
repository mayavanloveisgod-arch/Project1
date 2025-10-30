import 'package:flutter/material.dart';


class pogo extends StatefulWidget {
  const pogo({super.key});

  @override
  State<pogo> createState() => _pogoState();
}

class _pogoState extends State<pogo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: NestedScrollView(
         headerSliverBuilder: (BuildContext,bool)
         {
           return [
             SliverAppBar(

               expandedHeight: 400,
               flexibleSpace: FlexibleSpaceBar(
                 background: Container(
                   decoration: BoxDecoration(
                     gradient: LinearGradient(
                         colors:[
                           Colors.green,
                           Colors.black,
                         ],
                       stops: [0.0,1.0],
                       begin: FractionalOffset.topCenter,
                       end: FractionalOffset.topCenter,
                       tileMode: TileMode.repeated
                     ),
                   ),
                   child: Column(
                     children: [
                       Padding(
                         padding: const EdgeInsets.all(25.0),
                         child: Container(
                           height: 250,
                           width: 250,
                           decoration: BoxDecoration(
                             border: Border.all(),
                             image: DecorationImage(image: AssetImage("assets/img_1.png"),fit: BoxFit.fill),
                           ),
                         ),

                       )
                     ],
                   )

                 ),
               ),
             ),
           ];
         },
         body: Column(
           children: [
             CircleAvatar(

             ),
             CircleAvatar(),
             CircleAvatar(),
             CircleAvatar(),
             CircleAvatar(),
           ],
         )
     )
    );
  }
}
