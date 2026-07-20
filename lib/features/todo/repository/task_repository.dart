import 'package:to_do_app/database/app_database.dart';


class TaskRepository {

  TaskRepository(this.database);

  final AppDatabase database;


  Future<List<Task>> getTasks() {
    return database.getTasks();
  }


  Future<int> addTask(TasksCompanion task) {
    return database.addTask(task);
  }


  Future<bool> updateTask(Task task) {
    return database.updateTask(task);
  }


  Future<int> deleteTask(int id) {
    return database.deleteTask(id);
  }

}