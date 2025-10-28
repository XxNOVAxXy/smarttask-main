import '../entities/task_entity.dart';
import '../repositories/tasks_repository.dart';
import '../../../../core/network/network_exceptions.dart'; // Explicit import
import '../../../../core/utils/result.dart';

class CreateTask {
  final TasksRepository _repository;

  CreateTask(this._repository);

  Future<Result<TaskEntity, NetworkException>> call(TaskEntity task) async {
    // When creating a task, the ID should not be provided by the client.
    // The repository will handle assigning an ID.
    // We create a new TaskEntity with a placeholder ID for the repository.
    final taskToCreate = TaskEntity(
      id: 0, // Placeholder, as the repository will assign a real ID
      title: task.title,
      description: task.description,
      completed: task.completed,
    );
    return _repository.createTask(taskToCreate);
  }
}
