import 'package:flutter/material.dart';
import 'package:spark/chat2.dart' hide ChatPage;
import 'chatpage.dart';
import 'fix.dart';
import 'homepage.dart';
import 'new.dart';
import 'profile.dart';

class Whatsapp extends StatefulWidget {
  const Whatsapp({super.key});

  @override
  State<Whatsapp> createState() => _WhatsappState();
}

class _WhatsappState extends State<Whatsapp> {
  List<Map<String, String>> chatList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Whatsapp",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
        ),
        actions: [
          Icon(Icons.qr_code_scanner),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.camera_alt_outlined),
          ),
          Icon(Icons.more_vert_outlined),
        ],
      ),
      body: Container(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: "Ask Meta AI or Search",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: chatList.length,
                itemBuilder: (context, index) {
                  return
                    ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(chatList[index]['title'] ?? ""),
                    subtitle: Text(chatList[index]['subtitle'] ?? ""),
                    trailing: Text(chatList[index]['date'] ?? ""),
                      onTap: (){
                       Navigator.push(context,MaterialPageRoute(builder: (context)=>ChatPage(username: '',)));
                      },
                    );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>Profile()),
          );

          if (result != null) {
            setState(() {
              chatList.add(result);
            });
          }
        },
        backgroundColor: Colors.green,
        child: Icon(Icons.add_comment_sharp, color: Colors.black),
      ),
    );
  }

  chatttt({required String username}) {}
}
