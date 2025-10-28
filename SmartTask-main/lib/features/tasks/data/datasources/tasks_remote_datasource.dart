import 'package:smart_task_manager/core/network/dio_client.dart';
import 'package:smart_task_manager/features/tasks/data/models/task_model.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart'; // Add this import

class TasksRemoteDataSource {
  final List<TaskModel> _tasks = []; // In-memory storage
  int _nextId = 1; // For assigning unique IDs

  TasksRemoteDataSource();

  // POST: Crear una nueva tarea
  Future<TaskModel> createTask(TaskModel task) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    final newTask = task.copyWith(id: _nextId++);
    _tasks.add(newTask);
    return newTask;
  }

  // GET: Obtener detalles de una tarea
  Future<TaskModel> getTaskDetails(int taskId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    final task = _tasks.firstWhere(
      (t) => t.id == taskId,
      orElse: () => throw NetworkException('Recurso no encontrado.'),
    );
    return task;
  }

  // GET: Obtener todas las tareas
  Future<List<TaskModel>> getAllTasks() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_tasks); // Return a copy to prevent external modification
  }

  // DELETE: Eliminar una tarea
  Future<void> deleteTask(int taskId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    _tasks.removeWhere((task) => task.id == taskId);
  }

  // PUT: Actualizar una tarea existente
  Future<TaskModel> updateTask(TaskModel task) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      return task;
    } else {
      throw NetworkException('Recurso no encontrado.');
    }
  }
}
