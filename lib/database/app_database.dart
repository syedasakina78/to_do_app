import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'tables/app''_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Tasks],
)
class AppDatabase extends _$AppDatabase {

  AppDatabase() : super(
    driftDatabase(name: 'todo_database'),
  );


  @override
  int get schemaVersion => 1;


  Future<List<Task>> getTasks() {
    return select(tasks).get();
  }


  Future<int> addTask(TasksCompanion task) {
    return into(tasks).insert(task);
  }


  Future<bool> updateTask(Task task) {
    return update(tasks).replace(task);
  }


  Future<int> deleteTask(int id) {
    return (delete(tasks)
      ..where((task) => task.id.equals(id)))
        .go();
  }

}