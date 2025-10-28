import '../entities/task_entity.dart';
import '../repositories/tasks_repository.dart';
import '../../../../core/network/network_exceptions.dart'; // Explicit import
import '../../../../core/utils/result.dart';

class GetTaskDetails {
  final TasksRepository _repository;

  GetTaskDetails(this._repository);

  Future<Result<TaskEntity, NetworkException>> call(int taskId) async {
    return _repository.getTaskDetails(taskId);
  }
}
