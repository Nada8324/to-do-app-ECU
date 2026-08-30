import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:to_do_app/task_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController taskController = TextEditingController();
  final Box<TaskModel> tasksBox = Hive.box('tasksbox');

  void add() {
    if (taskController.text.isEmpty) {
      return;
    }
    tasksBox.add(TaskModel(title: taskController.text.trim(),));
    setState(() {});
    taskController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(15),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  final TaskModel? task = tasksBox.getAt(index);
                  return Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: task!.isDone?Colors.green.shade100:
                           Color(0xffF3EFEE)
                          
                    ),
                    child: Row(
                      spacing: 8,
                      children: [
                       
                        Checkbox(value: task.isDone, onChanged: (value) {
                          
                        task.isDone=!task.isDone;
                        
                        tasksBox.putAt(index, task);
                        setState(() {
                          
                        });
                        },
                        
                        activeColor: Colors.green,
                        checkColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(5)),
                        ),
                        Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: .w700,
                            color: Color(0xff121212),
                            decoration: task.isDone? TextDecoration.lineThrough:TextDecoration.none
                          ),
                        ),
                        IconButton(
                          onPressed: () {tasksBox.deleteAt(index);
    setState(() {});},
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10);
                },
                itemCount: tasksBox.length,
              ),
            ),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: TextField(
                    controller: taskController,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: .w500,
                      color: Color(0xff222222),
                    ),
                    decoration: InputDecoration(
                      hintText: 'Write a task...',
                      hintStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: .w500,
                        color: Color(0xff222222),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: .none,
                      ),
                      fillColor: Color(0xffF3EFEE),
                      filled: true,
                    ),
                  ),
                ),
                InkWell(
                  onTap: add,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 21, vertical: 14),
                    decoration: BoxDecoration(
                      color: Color(0xff393433),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('Add', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}