import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/adapters.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController taskController = TextEditingController();
  final Box<String> tasksBox = Hive.box('tasks');

  void add() {
    if (taskController.text.isEmpty) {
      return;
    }
    tasksBox.add(taskController.text.trim());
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
                  final String? task=tasksBox.getAt(index);
                  return Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xffF3EFEE),
                    ),
                    child: Row(
                      spacing: 16,
                      children: [
                        Text(
                          task??"",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: .w700,
                            color: Color(0xff121212),
                          ),
                        ),
                        IconButton(onPressed: () {
                          tasksBox.deleteAt(index);
                          setState(() {
                            
                          });
                        }, icon: Icon(Icons.delete)),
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
