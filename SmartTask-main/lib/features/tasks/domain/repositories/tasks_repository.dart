import 'package:smart_task_manager/core/utils/result.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart'; // Import NetworkException

abstract class TasksRepository {
  Future<Result<TaskEntity, NetworkException>> createTask(TaskEntity task);
  Future<Result<TaskEntity, NetworkException>> getTaskDetails(int taskId);
  Future<Result<List<TaskEntity>, NetworkException>> getAllTasks();
  Future<Result<void, NetworkException>> deleteTask(int taskId);
  Future<Result<TaskEntity, NetworkException>> updateTask(TaskEntity task);
}
