import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/get_all_tasks.dart';
import '../../domain/usecases/get_task_details.dart';
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/delete_task.dart'; // Import the new use case
import '../../domain/usecases/update_task.dart'; // Import the new use case

import 'tasks_state.dart'; // Import the state file

class TasksCubit extends Cubit<TasksState> {
  final GetAllTasks _getAllTasks;
  final GetTaskDetails _getTaskDetails;
  final CreateTask _createTask;
  final DeleteTask _deleteTask; // Declare the new use case
  final UpdateTask _updateTask; // Declare the new use case

  TasksCubit(
    this._getAllTasks,
    this._getTaskDetails,
    this._createTask,
    this._deleteTask,
    this._updateTask,
  ) : super(const TasksState.initial());

  Future<void> loadAllTasks() async {
    emit(const TasksState.loading());
    final result = await _getAllTasks();
    result.when(
      success: (tasks) => emit(TasksState.loaded(tasks: tasks, filteredTasks: tasks)),
      failure: (error) => emit(TasksState.error(error: error)),
    );
  }

  void searchTasks(String searchTerm) {
    state.map(
      initial: (_) {},
      loading: (_) {},
      loaded: (loadedState) {
        final filtered = loadedState.tasks
            .where((task) =>
                task.title.toLowerCase().contains(searchTerm.toLowerCase()) ||
                task.description.toLowerCase().contains(searchTerm.toLowerCase()))
            .toList();
        emit(TasksState.loaded(
          tasks: loadedState.tasks,
          filteredTasks: filtered,
          searchTerm: searchTerm,
        ));
      },
      error: (_) {},
    );
  }

  Future<void> loadTaskDetails(int taskId) async {
    // Check if the task is already in the current loaded state
    TaskEntity? existingTask;
    state.map(
      initial: (_) {},
      loading: (_) {},
      loaded: (loadedState) {
        existingTask = loadedState.tasks.firstWhereOrNull((task) => task.id == taskId);
      },
      error: (errorState) {},
    );

    if (existingTask != null) {
      emit(TasksState.loaded(tasks: [existingTask!]));
      return;
    }

    emit(
      const TasksState.loading(),
    ); // Or a more specific state like TasksState.loadingDetails
    final result = await _getTaskDetails(taskId);
    result.when(
      success: (task) => emit(
        TasksState.loaded(tasks: [task], filteredTasks: [task]),
      ), // For simplicity, emit a list with one task
      failure: (error) => emit(TasksState.error(error: error)),
    );
  }

  Future<void> addNewTask(TaskEntity task) async {
    emit(
      const TasksState.loading(),
    ); // Or a more specific state like TasksState.creatingTask
    final result = await _createTask(task);
    result.when(
      success: (_) =>
          loadAllTasks(), // Reload all tasks after successful creation
      failure: (error) => emit(TasksState.error(error: error)),
    );
  }

  Future<void> deleteTask(int taskId) async {
    emit(
      const TasksState.loading(),
    ); // Or a more specific state like TasksState.deletingTask
    final result = await _deleteTask(taskId);
    result.when(
      success: (_) {
        state.map(
          initial: (_) {},
          loading: (_) {},
          loaded: (loadedState) {
            final updatedTasks = loadedState.tasks
                .where((task) => task.id != taskId)
                .toList();
            final updatedFilteredTasks = loadedState.filteredTasks
                .where((task) => task.id != taskId)
                .toList();
            emit(TasksState.loaded(tasks: updatedTasks, filteredTasks: updatedFilteredTasks, searchTerm: loadedState.searchTerm));
          },
          error: (errorState) {},
        );
      },
      failure: (error) => emit(TasksState.error(error: error)),
    );
  }

  Future<void> updateExistingTask(TaskEntity task) async {
    emit(
      const TasksState.loading(),
    ); // Or a more specific state like TasksState.updatingTask
    final result = await _updateTask(task);
    result.when(
      success: (_) =>
          loadAllTasks(), // Reload all tasks after successful update
      failure: (error) => emit(TasksState.error(error: error)),
    );
  }

  Future<void> toggleTaskCompletion(int taskId) async {
    state.mapOrNull(
      loaded: (loadedState) async {
        final taskToToggle = loadedState.tasks.firstWhereOrNull((task) => task.id == taskId);
        if (taskToToggle != null) {
          final updatedTask = taskToToggle.copyWith(completed: !taskToToggle.completed);
          final result = await _updateTask(updatedTask);
          result.when(
            success: (_) => loadAllTasks(),
            failure: (error) => emit(TasksState.error(error: error)),
          );
        }
      },
    );
  }
}
