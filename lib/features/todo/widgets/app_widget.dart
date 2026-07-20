import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:to_do_app/database/app_database.dart';
import 'package:to_do_app/features/todo/providers/task_provider.dart';
import 'package:to_do_app/features/todo/screens/edit_screen.dart';



class AppWidget extends ConsumerWidget {


  final Task task;


  const AppWidget({
    super.key,
    required this.task,
  });



  @override
  Widget build(BuildContext context, WidgetRef ref) {


    return Card(

      margin: const EdgeInsets.all(8),


      child: ListTile(


        leading: Checkbox(

          value: task.isCompleted,


          onChanged: (value) {


            ref
                .read(taskProvider.notifier)
                .updateTask(

              task.copyWith(
                isCompleted: value,
              ),

            );


          },

        ),



        title: Text(
          task.title,
        ),



        subtitle: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,


          children: [


            Text(
              task.description ?? "",
            ),


            Text(
              task.isCompleted
                  ? "Completed"
                  : "Pending",
            ),


          ],

        ),



        trailing: Row(

          mainAxisSize: MainAxisSize.min,


          children: [


            IconButton(

              icon: const Icon(Icons.edit),


              onPressed: () {


                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (context) {

                      return EditScreen(
                        task: task,
                      );

                    },

                  ),

                );


              },

            ),



            IconButton(

              icon: const Icon(Icons.delete),


              onPressed: () {


                ref
                    .read(taskProvider.notifier)
                    .deleteTask(task.id);


              },

            ),


          ],

        ),

      ),

    );


  }

}