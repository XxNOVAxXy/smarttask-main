import 'package:smart_task_manager/features/tasks/presentation/pages/task_details_page.dart';
import 'package:collection/collection.dart'; // Import for firstWhereOrNull
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/core/network/dio_client.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart'; // Import NetworkException
import 'package:smart_task_manager/core/utils/result.dart'; // Import the Result type
import 'package:smart_task_manager/features/tasks/data/datasources/task_local_data_source.dart'; // Import local data source
import 'package:smart_task_manager/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:smart_task_manager/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task_entity.dart'; // Corrected import
import 'package:smart_task_manager/features/tasks/domain/usecases/create_task.dart';
import 'package:smart_task_manager/features/tasks/domain/usecases/delete_task.dart'; // Import the new use case
import 'package:smart_task_manager/features/tasks/domain/usecases/get_all_tasks.dart';
import 'package:smart_task_manager/features/tasks/domain/usecases/get_task_details.dart';
import 'package:smart_task_manager/features/tasks/domain/usecases/update_task.dart'; // Import the new use case

// Providers for dependencies
final dioClientProvider = Provider<DioClient>((ref) => DioClient());
final tasksRemoteDataSourceProvider = Provider<TasksRemoteDataSource>(
  (ref) => TasksRemoteDataSource(),
);

final tasksLocalDataSourceProvider = Provider<TaskLocalDataSource>(
  (ref) => TaskLocalDataSourceImpl(),
);

final tasksRepositoryProvider = Provider<TasksRepositoryImpl>(
  (ref) => TasksRepositoryImpl(
    ref.read(tasksRemoteDataSourceProvider),
    ref.read(tasksLocalDataSourceProvider),
  ),
);
// Use Case Providers
final getAllTasksUseCaseProvider = Provider<GetAllTasks>(
  (ref) => GetAllTasks(ref.read(tasksRepositoryProvider)),
);
final getTaskDetailsUseCaseProvider = Provider<GetTaskDetails>(
  (ref) => GetTaskDetails(ref.read(tasksRepositoryProvider)),
);
final createTaskUseCaseProvider = Provider<CreateTask>(
  (ref) => CreateTask(ref.read(tasksRepositoryProvider)),
);
final deleteTaskUseCaseProvider = Provider<DeleteTask>(
  (ref) => DeleteTask(ref.read(tasksRepositoryProvider)),
); // New use case provider
final updateTaskUseCaseProvider = Provider<UpdateTask>(
  (ref) => UpdateTask(ref.read(tasksRepositoryProvider)),
); // New use case provider

final tasksProvider = AsyncNotifierProvider<TasksNotifier, List<TaskEntity>>(
  TasksNotifier.new,
);

class TasksNotifier extends AsyncNotifier<List<TaskEntity>> {
  List<TaskEntity> _allTasks = []; // Stores all tasks fetched initially
  List<TaskEntity> _filteredTasks = []; // Stores currently displayed tasks (filtered or all)

  @override
  Future<List<TaskEntity>> build() async {
    _allTasks = await _fetchTasks();
    return _filteredTasks = _allTasks;
  }

  void searchTasks(String query) {
    if (query.isEmpty) {
      state = AsyncData(_allTasks);
      _filteredTasks = _allTasks;
    } else {
      _filteredTasks = _allTasks
          .where((task) =>
              task.title.toLowerCase().contains(query.toLowerCase()) ||
                  task.description
                      .toLowerCase()
                      .contains(query.toLowerCase()))
          .toList();
      state = AsyncData(_filteredTasks);
    }
  }

  Future<List<TaskEntity>> _fetchTasks() async {
    final getAllTasks = ref.read(getAllTasksUseCaseProvider);
    final result = await getAllTasks();
    return result.when(
      success: (tasks) {
        _allTasks = tasks.take(5).toList();
        _filteredTasks = _allTasks;
        return _allTasks;
      },
      failure: (error) => throw error,
    );
  }

  Future<Result<TaskEntity, NetworkException>> createTask(
    String title,
    String description,
    bool completed,
  ) async {
    state = const AsyncLoading();
    final createTaskUseCase = ref.read(createTaskUseCaseProvider);
    final newTask = TaskEntity(
      id: 0,
      title: title,
      description: description,
      completed: completed,
    );
    final result = await createTaskUseCase(newTask);

    result.when(
      success: (createdTask) {
        _allTasks = [..._allTasks, createdTask];
        _filteredTasks = [..._filteredTasks, createdTask];
        state = AsyncData(_filteredTasks);
      },
      failure: (error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
    return result;
  }

  Future<Result<TaskEntity, NetworkException>> getTaskDetails(
    int taskId,
  ) async {
    final localTask = _allTasks.firstWhereOrNull((task) => task.id == taskId);
    if (localTask != null) {
      return Result.success(localTask);
    }

    state = const AsyncLoading();
    final getTaskDetailsUseCase = ref.read(getTaskDetailsUseCaseProvider);
    final result = await getTaskDetailsUseCase(taskId);

    return result.when(
      success: (task) {
        if (!_allTasks.any((t) => t.id == task.id)) {
          _allTasks = [..._allTasks, task];
        }
        state = AsyncData(_filteredTasks);
        return Result.success(task);
      },
      failure: (error) {
        state = AsyncError(error, StackTrace.current);
        return Result.failure(error);
      },
    );
  }

  Future<void> deleteTask(int taskId) async {
    state = const AsyncLoading();
    final deleteTaskUseCase = ref.read(deleteTaskUseCaseProvider);
    final result = await deleteTaskUseCase(taskId);

    result.when(
      success: (_) {
        _allTasks.removeWhere((task) => task.id == taskId);
        _filteredTasks.removeWhere((task) => task.id == taskId);
        state = AsyncData(_filteredTasks);
      },
      failure: (error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
  }

  Future<Result<TaskEntity, NetworkException>> updateTask(
    TaskEntity task,
  ) async {
    state = const AsyncLoading();
    final updateTaskUseCase = ref.read(updateTaskUseCaseProvider);
    final result = await updateTaskUseCase(task);

    result.when(
      success: (updatedTask) {
        _allTasks = _allTasks
            .map((t) => t.id == updatedTask.id ? updatedTask : t)
            .toList();
        _filteredTasks = _filteredTasks
            .map((t) => t.id == updatedTask.id ? updatedTask : t)
            .toList();
        state = AsyncData(_filteredTasks);
        ref.invalidate(taskDetailsProvider(updatedTask.id));
      },
      failure: (error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
    return result;
  }

  Future<void> toggleTaskCompletion(int taskId) async {
    final taskIndex = _allTasks.indexWhere((task) => task.id == taskId);
    if (taskIndex == -1) return;

    final taskToToggle = _allTasks[taskIndex];
    final updatedTask = taskToToggle.copyWith(completed: !taskToToggle.completed);

    final result = await ref.read(updateTaskUseCaseProvider)(updatedTask);

    result.when(
      success: (t) {
        _allTasks = List.from(_allTasks)..[taskIndex] = t;
        _filteredTasks = _filteredTasks.map(
          (task) => task.id == taskId ? t : task,
        ).toList();
        state = AsyncData(_filteredTasks);
      },
      failure: (error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
  }
}
