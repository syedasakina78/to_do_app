import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' show Value;
import 'package:to_do_app/database/app_database.dart';
import 'package:to_do_app/features/todo/providers/task_provider.dart';

class EditScreen extends ConsumerStatefulWidget {

  final Task task;

  const EditScreen({
    super.key,
    required this.task,
  });

  @override
  ConsumerState<EditScreen> createState() {

    return EditScreenState();

  }

}

class EditScreenState extends ConsumerState<EditScreen> {

  late TextEditingController titleController;
  late TextEditingController descriptionController;

  @override
  void initState() {

    super.initState();

    titleController =
        TextEditingController(
          text: widget.task.title,
        );

    descriptionController =
        TextEditingController(
          text: widget.task.description,
        );


  }
  void updateTask() {

    Task task = widget.task.copyWith(

      title: titleController.text,

      description: Value(
        descriptionController.text,
      ),

    );

    ref
        .read(taskProvider.notifier)
        .updateTask(task);

    Navigator.pop(context);

  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Edit Task",
        ),
      ),



      body: Padding(

        padding: const EdgeInsets.all(16),


        child: Column(

          children: [


            TextField(

              controller: titleController,

            ),



            TextField(

              controller: descriptionController,

            ),



            ElevatedButton(

              onPressed: updateTask,


              child: const Text(
                "Update",
              ),

            )


          ],

        ),

      ),

    );

  }

}