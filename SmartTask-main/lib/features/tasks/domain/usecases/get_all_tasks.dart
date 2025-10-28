import '../entities/task_entity.dart';
import '../repositories/tasks_repository.dart';
import '../../../../core/network/network_exceptions.dart'; // Explicit import
import '../../../../core/utils/result.dart';

class GetAllTasks {
  final TasksRepository _repository;

  GetAllTasks(this._repository);

  Future<Result<List<TaskEntity>, NetworkException>> call() async {
    return _repository.getAllTasks();
  }
}
