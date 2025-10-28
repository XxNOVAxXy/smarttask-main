import 'package:smart_task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:smart_task_manager/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:smart_task_manager/features/tasks/data/datasources/task_local_data_source.dart'; // Import local data source
import 'package:smart_task_manager/core/network/network_exceptions.dart';
import 'package:smart_task_manager/core/utils/result.dart'; // Import the Result type
import 'package:smart_task_manager/features/tasks/data/models/task_model.dart'; // Import TaskModel
import 'package:collection/collection.dart'; // Import for firstOrNull

class TasksRepositoryImpl implements TasksRepository {
  final TasksRemoteDataSource _remoteDataSource;
  final TaskLocalDataSource _localDataSource; // Add local data source

  TasksRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Result<TaskEntity, NetworkException>> createTask(
    TaskEntity task,
  ) async {
    try {
      final taskModel = await _remoteDataSource.createTask(
        TaskModel(
          title: task.title,
          description: task.description,
          completed: task.completed,
        ),
      );
      // Ensure id is not null before creating TaskEntity
      if (taskModel.id == null) {
        return Result.failure(
          NetworkException('Task ID cannot be null after creation.'),
        );
      }
      final createdTaskEntity = TaskEntity(
        id: taskModel.id!,
        title: taskModel.title,
        description: taskModel.description,
        completed: taskModel.completed,
      );
      await _localDataSource.saveTask(
        createdTaskEntity,
      ); // Save to local data source
      // Convierte el Modelo (datos) a Entidad (negocio)
      return Result.success(createdTaskEntity);
    } on NetworkException catch (e) {
      return Result.failure(e); // Return the custom network exception
    } catch (e) {
      return Result.failure(NetworkException('Fallo al crear la tarea: $e'));
    }
  }

  @override
  Future<Result<TaskEntity, NetworkException>> getTaskDetails(
    int taskId,
  ) async {
    try {
      // Try to get from local data source first
      final localTasks = await _localDataSource.getTasks();
      final localTask = localTasks
          .where((task) => task.id == taskId)
          .firstOrNull;

      if (localTask != null) {
        return Result.success(localTask);
      }

      final taskModel = await _remoteDataSource.getTaskDetails(taskId);
      // Ensure id is not null before creating TaskEntity
      if (taskModel.id == null) {
        return Result.failure(
          NetworkException('Task ID cannot be null when fetching details.'),
        );
      }
      final fetchedTaskEntity = TaskEntity(
        id: taskModel.id!,
        title: taskModel.title,
        description: taskModel.description,
        completed: taskModel.completed,
      );
      await _localDataSource.saveTask(
        fetchedTaskEntity,
      ); // Save to local data source
      // Convierte el Modelo (datos) a Entidad (negocio)
      return Result.success(fetchedTaskEntity);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(NetworkException('Fallo al obtener la tarea: $e'));
    }
  }

  @override
  Future<Result<List<TaskEntity>, NetworkException>> getAllTasks() async {
    try {
      final localTasks = await _localDataSource.getTasks();
      if (localTasks.isNotEmpty) {
        return Result.success(localTasks);
      }

      final taskModels = await _remoteDataSource.getAllTasks();
      final taskEntities = taskModels.map((taskModel) {
        // Ensure id is not null before creating TaskEntity
        if (taskModel.id == null) {
          throw NetworkException('Task ID cannot be null for a fetched task.');
        }
        return TaskEntity(
          id: taskModel.id!,
          title: taskModel.title,
          description: taskModel.description,
          completed: taskModel.completed,
        );
      }).toList();
      for (final task in taskEntities) {
        await _localDataSource.saveTask(task);
      }
      return Result.success(taskEntities);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(
        NetworkException('Fallo al obtener todas las tareas: $e'),
      );
    }
  }

  @override
  Future<Result<void, NetworkException>> deleteTask(int taskId) async {
    try {
      await _remoteDataSource.deleteTask(taskId);
      await _localDataSource.deleteTask(
        taskId,
      ); // Delete from local data source
      return Result.success(null);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(NetworkException('Fallo al eliminar la tarea: $e'));
    }
  }

  @override
  Future<Result<TaskEntity, NetworkException>> updateTask(
    TaskEntity task,
  ) async {
    try {
      TaskModel updatedTaskModel;
      try {
        updatedTaskModel = await _remoteDataSource.updateTask(
          TaskModel(
            id: task.id,
            title: task.title,
            description: task.description,
            completed: task.completed,
          ),
        );
      } on NetworkException catch (e) {
        // If remote update fails (e.g., resource not found), try local update
        if (e.message == 'Recurso no encontrado.') {
          await _localDataSource.updateTask(task);
          return Result.success(task);
        } else {
          rethrow; // Re-throw other network exceptions
        }
      }

      // Ensure id is not null before creating TaskEntity
      if (updatedTaskModel.id == null) {
        return Result.failure(
          NetworkException('Task ID cannot be null after update.'),
        );
      }
      // Convierte el Modelo (datos) a Entidad (negocio)
      final updatedTaskEntity = TaskEntity(
        id: updatedTaskModel.id!,
        title: updatedTaskModel.title,
        description: updatedTaskModel.description,
        completed: updatedTaskModel.completed,
      );
      await _localDataSource.updateTask(
        updatedTaskEntity,
      ); // Update local data source
      return Result.success(updatedTaskEntity);
    } on NetworkException catch (e) {
      return Result.failure(e);
    } catch (e) {
      return Result.failure(
        NetworkException('Fallo al actualizar la tarea: $e'),
      );
    }
  }
}
