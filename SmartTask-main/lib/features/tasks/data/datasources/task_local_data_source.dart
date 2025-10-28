import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task_entity.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskEntity>> getTasks();
  Future<void> saveTask(TaskEntity task);
  Future<void> deleteTask(int id);
  Future<void> updateTask(TaskEntity task);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  static const String _taskBoxName = 'tasks';

  @override
  Future<List<TaskEntity>> getTasks() async {
    final box = await Hive.openBox<TaskEntity>(_taskBoxName);
    return box.values.toList();
  }

  @override
  Future<void> saveTask(TaskEntity task) async {
    final box = await Hive.openBox<TaskEntity>(_taskBoxName);
    await box.put(task.id, task);
  }

  @override
  Future<void> deleteTask(int id) async {
    final box = await Hive.openBox<TaskEntity>(_taskBoxName);
    await box.delete(id);
  }

  @override
  Future<void> updateTask(TaskEntity task) async {
    final box = await Hive.openBox<TaskEntity>(_taskBoxName);
    await box.put(task.id, task);
  }
}
