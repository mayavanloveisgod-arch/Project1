import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedMeal = "Breakfast";

  Map<String, bool> tasks = {
    "Exercise": false,
    "Read": false,
    "Code": false,
    "Meditate": false,
  };
  void _showSummary() {
    List<String> selectedTasks =
    tasks.entries.where((e) => e.value).map((e) => e.key).toList();

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Summary",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text("Meal: $selectedMeal"),
              SizedBox(height: 5),
              Text("Tasks: ${selectedTasks.isEmpty ? "None" : selectedTasks.join(", ")}"),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Drawer"),
      ),

      // Navigation Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Text("Navigation",
                  style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/settings');
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text("Select your meal:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            RadioListTile(
              title: Text("Breakfast"),
              value: "Breakfast",
              groupValue: selectedMeal,
              onChanged: (value) {
                setState(() {
                  selectedMeal = value!;
                });
              },
            ),
            RadioListTile(
              title: Text("Lunch"),
              value: "Lunch",
              groupValue: selectedMeal,
              onChanged: (value) {
                setState(() {
                  selectedMeal = value!;
                });
              },
            ),
            RadioListTile(
              title: Text("Dinner"),
              value: "Dinner",
              groupValue: selectedMeal,
              onChanged: (value) {
                setState(() {
                  selectedMeal = value!;
                });
              },
            ),
            SizedBox(height: 20),
            Text("Choose your daily tasks:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...tasks.keys.map((task) {
              return CheckboxListTile(
                title: Text(task),
                value: tasks[task],
                onChanged: (bool? value) {
                  setState(() {
                    tasks[task] = value!;
                  });
                },
              );
            }).toList(),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _showSummary,
              child: Text("View Summary"),
            ),
          ],
        ),
      ),
    );
  }
}
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Text("This is the Profile Page", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Center(
        child: Text("This is the Settings Page", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}