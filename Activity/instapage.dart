import 'package:flutter/material.dart';



class InstagramProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('spark.x_fly', style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.white,
          elevation: 1,
          actions: [
            Icon(Icons.add_box_outlined, color: Colors.black),
            SizedBox(width: 16),
            Icon(Icons.menu, color: Colors.black),
            SizedBox(width: 16),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    // Profile Picture
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage('assets/img_13.png'), // Replace with NetworkImage if needed
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStat("Posts", "120"),
                          _buildStat("Followers", "10K"),
                          _buildStat("Following", "200"),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              // Name and Bio
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Your Name", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Flutter Developer | Tech Enthusiast 🚀"),
                    Text("youtube.com/yourchannel", style: TextStyle(color: Colors.blue)),
                  ],
                ),
              ),
              SizedBox(height: 10),
              // Edit Profile Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Text("Edit Profile"),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              // Story Highlights
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildHighlight("Mankatha"),
                    _buildHighlight("Billa"),
                    _buildHighlight("Healer"),
                    _buildHighlight("Spark"),
                  ],
                ),
              ),
              Divider(),
              // Tabs
              TabBar(
                indicatorColor: Colors.black,
                tabs: [
                  Tab(icon: Icon(Icons.grid_on, color: Colors.black)),
                  Tab(icon: Icon(Icons.person_pin_outlined, color: Colors.black)),
                ],
              ),
              // Grid Posts (Only for first tab)
              Container(
                height: 400, // Set fixed height for GridView in nested scroll
                child: TabBarView(
                  children: [
                    _buildPostGrid(),
                    Center(child: Text("Tagged posts")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String count) {
    return Column(
      children: [
        Text(count, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label),
      ],
    );
  }

  Widget _buildHighlight(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey.shade300,
            child: Icon(Icons.add),
          ),
          SizedBox(height: 4),
          Text(title, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildPostGrid() {
    return GridView.builder(
      padding: EdgeInsets.all(2),
       physics: NeverScrollableScrollPhysics(), // To prevent scroll conflict with SingleChildScrollView
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: 9,
      itemBuilder: (context, index) {
        return Container(
          color: Colors.grey[300],
          child: Image.asset(
            'assets/img_12.png', // Use NetworkImage for dynamic posts
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}
