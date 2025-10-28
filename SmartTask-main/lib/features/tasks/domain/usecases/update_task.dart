import '../entities/task_entity.dart';
import '../repositories/tasks_repository.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../../../core/utils/result.dart';

class UpdateTask {
  final TasksRepository _repository;

  UpdateTask(this._repository);

  Future<Result<TaskEntity, NetworkException>> call(TaskEntity task) async {
    return _repository.updateTask(task);
  }
}
