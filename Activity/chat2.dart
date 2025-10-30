import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> messages = [
    {"isMe": true, "message": "Hi!", "status": "seen"},
    {"isMe": false, "message": "Hello!"},
    {"isMe": false, "message": "How are you?"},
    {"isMe": true, "message": "I'm fine.", "status": "delivered"},
    {"isMe": true, "message": "What about you?", "status": "sent"},
    {"isMe": false, "message": "enna macha?", "status": "sent"},
    {"isMe": false, "message": "Saptiya?", "status": "sent"},
  ];

  void sendMessage() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        messages.add({
          "isMe": true,
          "message": _controller.text,
          "status": "sent"
        });
      });
      _controller.clear();
    }
  }

  Widget _buildMessage(Map<String, dynamic> msg) {
    bool isMe = msg["isMe"];
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin:  EdgeInsets.symmetric(vertical: 5),
        padding:  EdgeInsets.all(10),
        constraints: BoxConstraints(
          maxWidth: 250,
        ),
        decoration: BoxDecoration(
          color: isMe ? Colors.green[200] : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft:  Radius.circular(10),
            topRight:  Radius.circular(10),
            bottomLeft: isMe ?  Radius.circular(10) : Radius.zero,
            bottomRight: isMe ? Radius.zero :  Radius.circular(10),
          ),
        ),
        child: Column(
          crossAxisAlignment:
          isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              msg["message"],
              style:  TextStyle(fontSize: 16),
            ),
            if (isMe)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                   SizedBox(width: 5),
                  Icon(
                    Icons.done_all,
                    size: 18,
                    color: msg["status"] == "seen"
                        ? Colors.blue
                        : Colors.grey,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFFE5DDD5),
      appBar: AppBar(
        backgroundColor:  Color(0xFF075E54),
        title: Row(
          children: [
             CircleAvatar(
              child: Icon(Icons.person),
            ),
             SizedBox(width: 10),
             Text("Contact"),
          ],
        ),
        actions:  [
          Icon(Icons.videocam),
          SizedBox(width: 15),
          Icon(Icons.call),
          SizedBox(width: 15),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding:  EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return _buildMessage(messages[index]);
              },
            ),
          ),
          Container(
            padding:  EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon:  Icon(Icons.emoji_emotions_outlined),
                  onPressed: () {},
                ),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration:  InputDecoration(
                      hintText: "Type a message",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon:  Icon(Icons.attach_file),
                  onPressed: () {},
                ),
                IconButton(
                  icon:  Icon(Icons.camera_alt),
                  onPressed: () {},
                ),
                CircleAvatar(
                  backgroundColor:  Color(0xFF25D366),
                  child: IconButton(
                    icon:  Icon(Icons.send, color: Colors.white),
                    onPressed: sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
