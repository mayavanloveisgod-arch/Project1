import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:spark/boat.dart';
import 'package:spark/flipkartfront.dart';
import 'package:spark/spotify1.dart';

class sigma extends StatefulWidget {
  const sigma({super.key});

  @override
  State<sigma> createState() => _sigmaState();
}

class _sigmaState extends State<sigma> {

  bool show = false;
  bool showw = false;
  TextEditingController ctrl =TextEditingController();
  TextEditingController ctrl2 =TextEditingController();
  TextEditingController ctrl1 = TextEditingController();

  sec(){
    setState(() {
      ctrl.text.isNotEmpty && ctrl1.text.isNotEmpty ? show = true : show = false;
    });
  }
  final _sigma =GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
          key: _sigma,
          child: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/img_20.png"),
                  fit: BoxFit.fill,
                )
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Container(
                      height: 300,
                      width: 300,
                      decoration: BoxDecoration(
                          border: Border.all(),
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(image: AssetImage("assets/img_2.png"),fit: BoxFit.fill)
                      ),
                      child:ClipRRect(
                        child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaY: 3,sigmaX: 3),
                            child:Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(3.0),
                                  child: Padding(
                                    padding: const EdgeInsets.all(3.0),
                                    child: TextFormField(
                                        controller: ctrl,
                                        onChanged: (i){
                                          sec();
                                        },
                                        decoration: InputDecoration(
                                            border: OutlineInputBorder(),
                                            icon: Icon(Icons.person),
                                            hintText: 'enter your name',

                                        ),
                                        validator: (Input){
                                          if(Input!.isEmpty|| Input==null|| Input.length<7)
                                          {
                                            return"pleaes enter valid name";
                                          }
                                          return null;
                                        }
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(3.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(3.0),
                                        child: TextFormField(
                                          controller: ctrl1,
                                          obscureText: !showw,
                                          onChanged: (u){
                                            sec();
                                          },
                                            keyboardType: TextInputType.emailAddress,

                                          decoration: InputDecoration(
                                            suffixIcon: IconButton(
                                                onPressed: (){
                                                  setState(() {
                                                    showw= !showw;
                                                  });
                                                },
                                            icon: Icon(showw ? Icons.visibility: Icons.visibility_off)),
                                            hintText: 'enter your password',

                                            border: OutlineInputBorder(),
                                            icon: Icon(Icons.key),

                                          ),
                                          validator: (Input){
                                            if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$').hasMatch(Input!))
                                            {
                                              return 'please enter your valid password';
                                            }
                                            return null;
                                          }
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Visibility(
                                    visible: show,
                                    child: ElevatedButton(onPressed: (){
                                      if(_sigma.currentState!.validate())
                                      {
                                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login succussfull")));
                                        Navigator.push(context,MaterialPageRoute(builder: (context)=>monster()));
                                      }
                                    }, child:Text("LOGIN") ))
                              ],
                            )),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
      ),
    );

  }
}
