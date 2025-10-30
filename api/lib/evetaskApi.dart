import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Moving extends StatefulWidget {
  const Moving({super.key});

  @override
  State<Moving> createState() => _MovingState();
}

class _MovingState extends State<Moving> {
  List<dynamic> todos = [];

  TextEditingController id = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController completed = TextEditingController();

  Future<void> addTodo() async {
    try {
      var response = await http.post(
        Uri.parse("https://jsonplaceholder.typicode.com/todos"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": int.tryParse(id.text) ?? 0,
          "title": title.text,
          "completed": completed.text.toLowerCase() == 'true',
        }),
      );

      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Todo Added Successfully!")),
        );
        fetchTodos();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to add todo")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    id.clear();
    title.clear();
    completed.clear();
  }
  Future<void> fetchTodos() async {
    try {
      var response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/todos"),
      );
      if (response.statusCode == 200) {
        var bodyData = jsonDecode(response.body);
        todos = bodyData;
        setState(() {});
      }
    } catch (e) {
      throw Exception(e);
    }
  }
  Future<void> updateTodo(String todoId) async {
    try {
      var response = await http.put(
        Uri.parse("https://jsonplaceholder.typicode.com/todos/30$todoId"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": int.tryParse(id.text) ?? 0,
          "title": title.text,
          "completed": completed.text.toLowerCase() == 'true',
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Todo Updated Successfully!")),
        );
        fetchTodos();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to update todo")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }
  Future<void> deleteTodo(String todoId) async {
    try {
      var response = await http.delete(
        Uri.parse("https://jsonplaceholder.typicode.com/todos/$todoId"),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Todo Deleted Successfully!")),
        );
        fetchTodos();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to delete todo")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  void initState() {
    super.initState();
    fetchTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:  Icon(Icons.arrow_back, color: Colors.white),
        backgroundColor: Colors.black,
        title:  Text(
          "Create a Todos Application",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration:  BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/img_5.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: id,
                  decoration:  InputDecoration(
                    prefixIcon: Icon(Icons.numbers),
                    hintText: "ID",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: title,
                  decoration:  InputDecoration(
                    prefixIcon: Icon(Icons.drive_file_rename_outline),
                    hintText: "Title",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: completed,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.done_all),
                    hintText: "Completed (true/false)",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: addTodo,
                child:  Text("Add Todo"),
              ),
              SizedBox(height: 20),
              Text("Fetched Todos:", style: TextStyle(fontWeight: FontWeight.bold)),
              ListView.builder(
                shrinkWrap: true,
                physics:  NeverScrollableScrollPhysics(),
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  var item = todos[index];
                  return ListTile(
                    title: Text(item["title"] ?? ""),
                    subtitle: Text("Completed: ${item["completed"]}"),
                    trailing: IconButton(
                      icon:  Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteTodo(item["id"].toString()),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
