import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;

import 'package:to_do_app/database/app_database.dart';
import 'package:to_do_app/features/todo/providers/task_provider.dart';


class AddTaskScreen extends ConsumerStatefulWidget {

  const AddTaskScreen({super.key});


  @override
  ConsumerState<AddTaskScreen> createState() {
    return _AddTaskScreenState();
  }

}


class _AddTaskScreenState extends ConsumerState<AddTaskScreen> {


  final titleController = TextEditingController();

  final descriptionController = TextEditingController();



  void addTask() {


    if (titleController.text.trim().isEmpty) {


      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

          content: Text(
            "Please enter task title",
          ),

        ),

      );


      return;

    }



    TasksCompanion task = TasksCompanion(

      title: Value(
        titleController.text.trim(),
      ),


      description: Value(
        descriptionController.text.trim(),
      ),

    );



    ref
        .read(taskProvider.notifier)
        .addTask(task);



    Navigator.pop(context);


  }



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Add Task",
        ),

      ),



      body: Padding(

        padding: const EdgeInsets.all(16),


        child: Column(

          children: [


            TextField(

              controller: titleController,

              decoration: const InputDecoration(

                labelText: "Task Title",

                border: OutlineInputBorder(),

              ),

            ),



            const SizedBox(height: 15),



            TextField(

              controller: descriptionController,

              decoration: const InputDecoration(

                labelText: "Description",

                border: OutlineInputBorder(),

              ),

            ),



            const SizedBox(height: 20),



            ElevatedButton(

              onPressed: addTask,


              child: const Text(
                "Add Task",
              ),

            ),

          ],

        ),

      ),

    );

  }



  @override
  void dispose() {

    titleController.dispose();

    descriptionController.dispose();

    super.dispose();

  }

}