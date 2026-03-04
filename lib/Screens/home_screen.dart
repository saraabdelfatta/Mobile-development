import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/Screens/add_task.dart';
import 'package:tasky/models/task_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? username;

  //create a lost of out model type
  List<TaskModel> task = [];

  //build in methode intilaisesed once it enter the page
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadUserName();
    _loadTask();
  }

  //load task
  void _loadTask() async {
    final pref = await SharedPreferences.getInstance();

    //get wait have been saved in shared preference
    final finalTask = pref.getString("task");

    //this will prefent me to go to this life if
    //if I am oppining the task for the first time

    if (finalTask != null) {
      final taskAfterDecoce = jsonDecode(finalTask) as List<dynamic>;
      //the first one handled the expetion if the task is free
      //bassed it expetion
      //final taskAfterDecoce = jsonDecode(finalTask ? " ") as List<dynamic>;

      //to load the data in the model (the countiner)
      final tasks = taskAfterDecoce.map((elements) {
        return TaskModel(
          taskName: elements["taskName"],
          taskDescription: elements["taskDescription"],
          isHighPriority: elements["isHighPriority"],
        );
      }).toList();

      setState(() {
        task = tasks;
      });
    }
  }

  //async becosue it is future widget
  Future<void> _loadUserName() async {
    final pref = await SharedPreferences.getInstance();
    //? becouse it is nullable
    setState(() {
      username = pref.getString("username");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        height: 44,
        child: FloatingActionButton.extended(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return AddTask();
                },
              ),
            );
          },
          backgroundColor: Color(0xFF15B86C),
          foregroundColor: Color(0xffFFFCFC),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(100),
          ),
          label: Text("Add New Task"),
          icon: Icon(Icons.add),
        ),
      ),

      backgroundColor: Color(0xFF181818),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  //this will allow the user to change the photo after deployment
                  //this by png
                  CircleAvatar(
                    backgroundImage: AssetImage("assets/images/Thumbnail.png"),
                  ),
                  SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Good Evening , $username",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffFFFCFC),
                        ),
                      ),
                      Text(
                        "One task at a time.One step closer.",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffC6C6C6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "Yuhuu ,Your work Is ",
                style: TextStyle(
                  color: Color(0XFFFFFCFC),
                  fontSize: 32,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Row(
                children: [
                  Text(
                    "almost done ! ",
                    style: TextStyle(
                      color: Color(0XFFFFFCFC),
                      fontSize: 32,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SvgPicture.asset("assets/images/waving-hand-.svg"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
