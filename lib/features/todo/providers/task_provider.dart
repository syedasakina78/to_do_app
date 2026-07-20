import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:to_do_app/database/app_database.dart';
import 'package:to_do_app/features/todo/repository/task_repository.dart';


final databaseProvider = Provider((ref) {

  return AppDatabase();

});


final taskRepositoryProvider = Provider((ref) {

  return TaskRepository(
    ref.read(databaseProvider),
  );

});


final taskProvider =
StateNotifierProvider<TaskNotifier, List<Task>>((ref) {

  return TaskNotifier(
    ref.read(taskRepositoryProvider),
  );

});



final loadingProvider = StateProvider<bool>((ref) {

  return false;

});



class TaskNotifier extends StateNotifier<List<Task>> {


  TaskNotifier(this.repository) : super([]);


  final TaskRepository repository;



  Future<void> loadTasks() async {

    state = await repository.getTasks();

  }



  Future<void> addTask(TasksCompanion task) async {

    await repository.addTask(task);

    loadTasks();

  }



  Future<void> deleteTask(int id) async {

    await repository.deleteTask(id);

    loadTasks();

  }



  Future<void> updateTask(Task task) async {

    await repository.updateTask(task);

    loadTasks();

  }


}