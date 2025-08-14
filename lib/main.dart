import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EmployeeScreen(),
    );
  }
}

class EmployeeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // String
    String employeeName = "Raja";

    // List
    List<String> teamMembers = ["Raja", "Vijay", "Naveen"];

    // Map
    Map<String, int> employeeExperience = {
      "HCL": 1998,
      "Wipro": 2022,
      "CTS": 2025
    };

    // Add operation in List
    List<String> updatedTeamMembers = List.from(teamMembers);
    updatedTeamMembers.add("Bala");

    // Update operation in Map
    Map<String, int> updatedExperience = Map.from(employeeExperience);
    updatedExperience["HCL"] = 2018;

    return Scaffold(
      appBar: AppBar(
        title: Text("Employee Info"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("employee name : $employeeName",
                  style: TextStyle(fontSize: 18)),
              SizedBox(height: 8),
              Text("team members names : $teamMembers",
                  style: TextStyle(fontSize: 18)),
              SizedBox(height: 8),
              Text("employee experience : $employeeExperience",
                  style: TextStyle(fontSize: 18)),
              Divider(height: 30, thickness: 2),
              Text("after adding  team member : $updatedTeamMembers",
                  style: TextStyle(fontSize: 18)),
              SizedBox(height: 8),
              Text("  update to 2018 : $updatedExperience",
                  style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}
