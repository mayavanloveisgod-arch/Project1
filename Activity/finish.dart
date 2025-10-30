import 'package:flutter/material.dart';

class suryaq extends StatefulWidget {
  @override
  _suryaqState createState() => _suryaqState();
}

class _suryaqState extends State<suryaq> {
  String selectedMeal = 'Breakfast';
  String? selectedItem;
  List<String> breakfastItems = ['dosa', 'idly', 'poori','pongal',];
  List<String> lunchItems = ['sambar rice', 'curd rice', 'briyani','tomato rice'];
  List<String> dinnerItems = ['dosa', 'chapathi', ' Chicken','noodles'];

  List<String> currentMealItems = [];
  List<String> tasks = ['Drink Water', 'Exercise', 'Read Book','Homework'];
  Map<String, bool> selectedTasks = {};

  @override
  void initState() {
    super.initState();
    selectedTasks = {for (var task in tasks) task: false};
    currentMealItems = breakfastItems;
  }

  void updateMealItems() {
    if (selectedMeal == 'Breakfast') {
      currentMealItems = breakfastItems;
    } else if (selectedMeal == 'Lunch') {
      currentMealItems = lunchItems;
    } else {
      currentMealItems = dinnerItems;
    }
    selectedItem = null;
  }

  void showSummary() {
    List<String> selectedTasksList = selectedTasks.entries
        .where((e) => e.value == true)
        .map((e) => e.key)
        .toList();

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Selected Meal: $selectedMeal', style: TextStyle(fontSize: 18)),
                SizedBox(height: 8),
                Text('Selected Item: ${selectedItem ?? "None"}', style: TextStyle(fontSize: 18)),
                SizedBox(height: 16),
                Text('Daily Tasks:', style: TextStyle(fontSize: 18)),
                ...selectedTasksList.map((task) => Text('- $task')),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

          title: Text('Meal Planner')),
      drawer: Drawer(
          child:ListView(
            children: [
              DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.pink,
                  ),
                  child: Text("Profile")),
              ListTile(
                leading: Icon(Icons.person),
                title: Text("Roshini"),
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("settings"),
              )
            ],
          )

      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: ['Breakfast', 'Lunch', 'Dinner'].map((meal) {
                return Row(
                  children: [
                    Radio<String>(
                      value: meal,
                      groupValue: selectedMeal,
                      onChanged: (value) {
                        setState(() {
                          selectedMeal = value!;
                          updateMealItems();
                        });
                      },
                    ),
                    Text(meal),
                  ],
                );
              }).toList(),
            ),

            SizedBox(height: 20),


            DropdownButton<String>(
              hint: Text('Select Item'),
              value: selectedItem,
              items: currentMealItems.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedItem = value;
                });
              },
            ),

            SizedBox(height: 20),


            Expanded(
              child: ListView(
                children: tasks.map((task) {
                  return CheckboxListTile(
                    title: Text(task),
                    value: selectedTasks[task],
                    onChanged: (bool? value) {
                      setState(() {
                        selectedTasks[task] = value!;
                      });
                    },
                  );
                }).toList(),
              ),
            ),


            ElevatedButton(
              onPressed: showSummary,
              child: Text('Show Summary'),
            ),
          ],
        ),
      ),
    );
  }
}