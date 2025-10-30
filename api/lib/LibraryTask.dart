import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Library extends StatefulWidget {
  const Library({super.key});

  @override
  State<Library> createState() => _LibraryState();
}

class _LibraryState extends State<Library> {
  List books = [];

  TextEditingController title = TextEditingController();
  TextEditingController author = TextEditingController();
  TextEditingController genre = TextEditingController();
  TextEditingController availabilityStatus = TextEditingController();

  void LibraryUpdate() async {
    try {
      var response = await http.post(
        Uri.parse("http://92.205.109.210:8051/library/create"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": title.text,
          "author": author.text,
          "genre": genre.text,
          "availabilityStatus": availabilityStatus.text,
          "__v": 0
        }),
      );

      var responseBody = jsonDecode(response.body);

      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(responseBody["message"])));
        setState(() {
          getBooks();
        });
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(responseBody["message"])));
        throw Exception("Failed to Add Data");
      }
    } catch (k) {
      throw Exception(k);
    }

    title.clear();
    author.clear();
    genre.clear();
    availabilityStatus.clear();
  }

  Future<void> getBooks() async {
    try {
      var response =
      await http.get(Uri.parse("http://92.205.109.210:8051/library/getall"));
      var bodyData = jsonDecode(response.body);
      books = bodyData["data"];
      setState(() {});
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> deleteBook(String id) async {
    try {
      var response =
      await http.delete(Uri.parse("http://92.205.109.210:8051/library/delete/$id"));
      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Book Deleted Successfully")));
        setState(() {
          getBooks();
        });
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Failed to delete book ${response.body}")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  Future<void> editBook(String id) async {
    try {
      var response = await http.put(
        Uri.parse("http://92.205.109.210:8051/library/update/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": title.text,
          "author": author.text,
          "genre": genre.text,
          "availabilityStatus": availabilityStatus.text,
          "__v": 0
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Book Updated Successfully")));
        setState(() {
          getBooks();
        });
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Failed to update book")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  void initState() {
    super.initState();
    getBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back, color: Colors.white),
        backgroundColor: Colors.black,
        title: Text(
          "LIBRARY API TASK",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/img_2.png"), fit: BoxFit.fill),
        ),
        child: Column(
          children: [
            Padding(
              padding:EdgeInsets.all(8.0),
              child: TextFormField(
                controller: title,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.title),
                  hintText: "title",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding:EdgeInsets.all(8.0),
              child: TextFormField(
                controller: author,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  hintText: "author",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding:  EdgeInsets.all(8.0),
              child: TextFormField(
                controller: genre,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.male),
                  hintText: "genre",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding:  EdgeInsets.all(8.0),
              child: TextFormField(
                controller: availabilityStatus,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.event_available),
                  hintText: "availabilityStatus",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding:  EdgeInsets.all(8.0),
              child: ElevatedButton(
                  onPressed: () {
                    LibraryUpdate();
                  },
                  child: Text("Update the Library")),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${book['title']}",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontStyle: FontStyle.italic,
                                  color: Colors.black87)),
                          Text("- ${book['author']}",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                          Text("- ${book['genre']}",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                          Text("- ${book['availabilityStatus']}",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  title.text = book['title'];
                                  author.text = book['author'];
                                  genre.text = book['genre'];
                                  availabilityStatus.text = book['availabilityStatus'];
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        backgroundColor: Colors.white,
                                        title: Text("Edit Book Details"),
                                        content: SingleChildScrollView(
                                          child: Column(
                                            children: [
                                              TextFormField(
                                                controller: title,
                                                decoration: InputDecoration(
                                                  prefixIcon: Icon(Icons.title),
                                                  hintText: "Title",
                                                  border: OutlineInputBorder(),
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              TextFormField(
                                                controller: author,
                                                decoration: InputDecoration(
                                                  prefixIcon: Icon(Icons.person),
                                                  hintText: "Author",
                                                  border: OutlineInputBorder(),
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              TextFormField(
                                                controller: genre,
                                                decoration: InputDecoration(
                                                  prefixIcon: Icon(Icons.category),
                                                  hintText: "Genre",
                                                  border: OutlineInputBorder(),
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              TextFormField(
                                                controller: availabilityStatus,
                                                decoration: InputDecoration(
                                                  prefixIcon: Icon(Icons.event_available),
                                                  hintText: "Availability Status",
                                                  border: OutlineInputBorder(),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: Text("Cancel"),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              editBook(book['_id']);
                                              Navigator.pop(context);
                                            },
                                            style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                                            child: Text("Save"),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                child: Text("Edit"),
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                              ),
                              SizedBox(width: 10),
                              ElevatedButton(
                                onPressed: () {
                                  deleteBook(book['_id']);
                                },
                                child: Text("Delete"),
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}