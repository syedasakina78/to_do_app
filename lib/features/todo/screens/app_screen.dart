import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:to_do_app/features/todo/providers/task_provider.dart';
import 'package:to_do_app/features/todo/widgets/app_widget.dart';
import 'package:to_do_app/features/todo/screens/add_screen.dart';



class AppScreen extends ConsumerStatefulWidget {

  const AppScreen({super.key});


  @override
  ConsumerState<AppScreen> createState() {

    return AppScreenState();

  }

}



class AppScreenState extends ConsumerState<AppScreen> {


  @override
  void initState() {

    super.initState();


    Future.microtask(() {

      ref.read(taskProvider.notifier).loadTasks();

    });

  }



  @override
  Widget build(BuildContext context) {


    final tasks = ref.watch(taskProvider);



    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "My Tasks",
        ),

      ),



      body: tasks.isEmpty


          ? const Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children: [

            Icon(
              Icons.task_alt,
              size: 70,
            ),


            SizedBox(height: 10),


            Text(
              "No tasks yet",
              style: TextStyle(
                fontSize: 18,
              ),
            ),

          ],

        ),

      )



          : ListView.builder(

        itemCount: tasks.length,


        itemBuilder: (context,index){


          return AppWidget(
            task: tasks[index],
          );


        },

      ),



      floatingActionButton: FloatingActionButton(

        onPressed: () {


          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (context){

                return const AddTaskScreen();

              },

            ),

          );


        },


        child: const Icon(Icons.add),

      ),


    );

  }

}