import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CrudPage extends StatefulWidget {
  const CrudPage({super.key});

  @override
  State<CrudPage> createState() => _CrudPageState();
}

class _CrudPageState extends State<CrudPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();

  Future<void> addData() async {
    final url = Uri.parse('https://spark-ac6e1-default-rtdb.firebaseio.com/users.json');

    final response = await http.post(
      url,
      body: json.encode({
        'name': nameController.text,
        'age': ageController.text,
      }),
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Data added successfully!')),
      );
      nameController.clear();
      ageController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(' Failed to add data!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Firebase CRUD - POST")),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.calendar_today),
                labelText: "Age",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: addData,
              icon: Icon(Icons.add),
              label: Text("Add Data"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class data {
  OcLVMybQInDOAfozE? ocLVMybQInDOAfozE;
  OcLVMybQInDOAfozE? ocLVUMvOQsD0nSMJ8;
  OcLVMybQInDOAfozE? ocLVJGd7E2cX00Vv8;
  OcLVMybQInDOAfozE? ocLVcbpSbeCZgMAyV;
  OcLVMybQInDOAfozE? ocLVfyb91lyphTT1p8;
  OcLVMybQInDOAfozE? ocL01LxA3JbGaiQPhIR;
  List<Findit>? findit;
  Users? users;

  data(
      {this.ocLVMybQInDOAfozE,
        this.ocLVUMvOQsD0nSMJ8,
        this.ocLVJGd7E2cX00Vv8,
        this.ocLVcbpSbeCZgMAyV,
        this.ocLVfyb91lyphTT1p8,
        this.ocL01LxA3JbGaiQPhIR,
        this.findit,
        this.users});

  data.fromJson(Map<String, dynamic> json) {
    ocLVMybQInDOAfozE = json['-OcL-v_MybQInDOAfozE'] != null
        ? new OcLVMybQInDOAfozE.fromJson(json['-OcL-v_MybQInDOAfozE'])
        : null;
    ocLVUMvOQsD0nSMJ8 = json['-OcL-v_UMvOQsD0nSMJ8'] != null
        ? new OcLVMybQInDOAfozE.fromJson(json['-OcL-v_UMvOQsD0nSMJ8'])
        : null;
    ocLVJGd7E2cX00Vv8 = json['-OcL-v_jGd7E2cX00Vv8'] != null
        ? new OcLVMybQInDOAfozE.fromJson(json['-OcL-v_jGd7E2cX00Vv8'])
        : null;
    ocLVcbpSbeCZgMAyV = json['-OcL-vcbp-SbeCZgMAyV'] != null
        ? new OcLVMybQInDOAfozE.fromJson(json['-OcL-vcbp-SbeCZgMAyV'])
        : null;
    ocLVfyb91lyphTT1p8 = json['-OcL-vfyb91lyphTT1p8'] != null
        ? new OcLVMybQInDOAfozE.fromJson(json['-OcL-vfyb91lyphTT1p8'])
        : null;
    ocL01LxA3JbGaiQPhIR = json['-OcL01LxA3JbGaiQPhIR'] != null
        ? new OcLVMybQInDOAfozE.fromJson(json['-OcL01LxA3JbGaiQPhIR'])
        : null;
    if (json['findit'] != null) {
      findit = <Findit>[];
      json['findit'].forEach((v) {
        findit!.add(new Findit.fromJson(v));
      });
    }
    users = json['users'] != null ? new Users.fromJson(json['users']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.ocLVMybQInDOAfozE != null) {
      data['-OcL-v_MybQInDOAfozE'] = this.ocLVMybQInDOAfozE!.toJson();
    }
    if (this.ocLVUMvOQsD0nSMJ8 != null) {
      data['-OcL-v_UMvOQsD0nSMJ8'] = this.ocLVUMvOQsD0nSMJ8!.toJson();
    }
    if (this.ocLVJGd7E2cX00Vv8 != null) {
      data['-OcL-v_jGd7E2cX00Vv8'] = this.ocLVJGd7E2cX00Vv8!.toJson();
    }
    if (this.ocLVcbpSbeCZgMAyV != null) {
      data['-OcL-vcbp-SbeCZgMAyV'] = this.ocLVcbpSbeCZgMAyV!.toJson();
    }
    if (this.ocLVfyb91lyphTT1p8 != null) {
      data['-OcL-vfyb91lyphTT1p8'] = this.ocLVfyb91lyphTT1p8!.toJson();
    }
    if (this.ocL01LxA3JbGaiQPhIR != null) {
      data['-OcL01LxA3JbGaiQPhIR'] = this.ocL01LxA3JbGaiQPhIR!.toJson();
    }
    if (this.findit != null) {
      data['findit'] = this.findit!.map((v) => v.toJson()).toList();
    }
    if (this.users != null) {
      data['users'] = this.users!.toJson();
    }
    return data;
  }
}

class OcLVMybQInDOAfozE {
  String? author;
  String? title;

  OcLVMybQInDOAfozE({this.author, this.title});

  OcLVMybQInDOAfozE.fromJson(Map<String, dynamic> json) {
    author = json['author'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['author'] = this.author;
    data['title'] = this.title;
    return data;
  }
}

class Findit {
  String? name;
  String? phnum;

  Findit({this.name, this.phnum});

  Findit.fromJson(Map<String, dynamic> json) {
    name = json['Name'];
    phnum = json['Phnum'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Name'] = this.name;
    data['Phnum'] = this.phnum;
    return data;
  }
}

class Users {
  OcL4aoQeq42XYC3CWu? ocL4aoQeq42XYC3CWu;

  Users({this.ocL4aoQeq42XYC3CWu});

  Users.fromJson(Map<String, dynamic> json) {
    ocL4aoQeq42XYC3CWu = json['-OcL4aoQeq42X_yC3CWu'] != null
        ? new OcL4aoQeq42XYC3CWu.fromJson(json['-OcL4aoQeq42X_yC3CWu'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.ocL4aoQeq42XYC3CWu != null) {
      data['-OcL4aoQeq42X_yC3CWu'] = this.ocL4aoQeq42XYC3CWu!.toJson();
    }
    return data;
  }
}

class OcL4aoQeq42XYC3CWu {
  String? age;
  String? name;

  OcL4aoQeq42XYC3CWu({this.age, this.name});

  OcL4aoQeq42XYC3CWu.fromJson(Map<String, dynamic> json) {
    age = json['age'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['age'] = this.age;
    data['name'] = this.name;
    return data;
  }
}

