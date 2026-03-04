class TaskModel {
  //variables

  final String taskName;
  final String taskDescription;
  final bool isHighPriority;

  //is the constructor
  TaskModel({
    required this.taskName,
    required this.taskDescription,
    required this.isHighPriority,
  });

  //we will but the map here
  //this is not mean that I have to do it here every single project
  //I am doing it here beacause I need to strucre the data
  //in the form of key and value <map>
  //convert the modle from jsut the data type to map

  Map<String, dynamic> toMap() {
    return {
       "taskName": taskDescription,
       "taskDescription": taskDescription,
        "isHighPriority": isHighPriority,

    };
  }

}
