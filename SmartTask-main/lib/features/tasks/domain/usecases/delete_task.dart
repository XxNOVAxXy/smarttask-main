import 'package:smart_task_manager/core/utils/result.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

class DeleteTask {
  final TasksRepository _repository;

  DeleteTask(this._repository);

  Future<Result<void, NetworkException>> call(int taskId) async {
    return await _repository.deleteTask(taskId);
  }
}
