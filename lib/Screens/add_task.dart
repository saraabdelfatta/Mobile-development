import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/models/task_model.dart';

class AddTask extends StatefulWidget {
  AddTask({super.key});

  @override
  State<AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<AddTask> {
  //TODO: DISPOSE THIS CONTROLLER
  final TextEditingController taskNameController = TextEditingController();

  final TextEditingController taskDescriptionController =
      TextEditingController();

  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  bool isHighPriority = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF181818),
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Color(0xFF181818),
        iconTheme: IconThemeData(color: Color(0XFFFFFCFC)),
        title: Text("New Task"),
        titleTextStyle: TextStyle(
          color: Color(0XFFFFFCFC),
          fontSize: 20,
          fontWeight: FontWeight.w400,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Form(
            key: _key,
            child: Column(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Task Name",
                        style: TextStyle(
                          color: Color(0xffFFFCFC),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 8),
                      TextFormField(
                        //validator related only to textformfiled
                        validator: (String? value) {
                          // if the valuse is empty or space
                          if (value!.trim().isEmpty || value == null) {
                            return "Please Enter Task Name";
                          }
                          return null;
                        },
                        //the down hand
                        //we decleare it as parameter
                        controller: taskNameController,
                        style: TextStyle(
                          color: Colors.white, //the color of written word
                        ),
                        decoration: InputDecoration(
                          //the decoration of field
                          //hint text
                          hintText: "Finish UI design for login screen",
                          hintStyle: TextStyle(color: Color(0xff6D6D6D)),
                          //the inside color
                          filled: true,
                          fillColor: Color(0xff282828),
                          //outer color
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        cursorColor: Colors.white,
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Task Description",
                        style: TextStyle(
                          color: Color(0xffFFFCFC),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 8),
                      TextFormField(
                        //validator related only to textformfiled
                        validator: (String? value) {
                          // if the valuse is empty or space
                          if (value!.trim().isEmpty || value == null) {
                            return "Please Enter Task Description";
                          }
                          return null;
                        },
                        //the down hand
                        //we decleare it as parameter
                        controller: taskDescriptionController,
                        style: TextStyle(
                          color: Colors.white, //the color of written word
                        ),
                        maxLines: 5,
                        decoration: InputDecoration(
                          //the decoration of field
                          //hint text
                          hintText:
                              "Finish onboarding UI and hand off to devs by Thursday.",
                          hintStyle: TextStyle(color: Color(0xff6D6D6D)),
                          //the inside color
                          filled: true,
                          fillColor: Color(0xff282828),
                          //outer color
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        cursorColor: Colors.white,
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "High Priority",
                            style: TextStyle(
                              color: Color(0xffFFFCFC),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Switch(
                            activeTrackColor: Color(0xFF15B86C),
                            value: isHighPriority,
                            onChanged: (bool value) {
                              setState(() {
                                isHighPriority = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                ElevatedButton.icon(
                  //async becouse it will wait
                  onPressed: () async {
                    if (_key.currentState?.validate() ?? false) {

                      //using the modle tos structure the data
                      //but I need to convert it to key and value app
                      TaskModel modle = TaskModel(
                        taskName: taskNameController.text,
                        taskDescription: taskDescriptionController.text,
                        isHighPriority: isHighPriority,
                      );

                      //shared Preferences
                      final pref = await SharedPreferences.getInstance();

                      //for list
                      final taskJson = pref.getString("tasks");
                      List<dynamic> listTask = [];

                      //chek if it is empty
                      if (taskJson != null) {
                        listTask = jsonDecode(taskJson);
                      }

                      //using the map that return in the modle as part of data strucre 
                      listTask.add(modle.toMap());

                      //encode and decode the dynamic
                      final taskEncode = jsonEncode(listTask);

                      //save
                      await pref.setString("tasks", taskEncode);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF15B86C),
                    foregroundColor: Color(0xffFFFCFC),
                    fixedSize: Size(MediaQuery.of(context).size.width, 40),
                  ),
                  label: Text("Add Task"),
                  icon: Icon(Icons.add),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
