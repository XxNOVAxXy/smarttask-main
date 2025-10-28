import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:smart_task_manager/features/tasks/presentation/providers/tasks_provider.dart'; // Import the correct provider file
import 'package:smart_task_manager/features/tasks/presentation/pages/edit_task_page.dart';
import 'package:smart_task_manager/core/utils/result.dart'; // Import Result

class TaskDetailsPage extends ConsumerWidget {
  const TaskDetailsPage({required this.taskId, super.key});

  final int taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskDetailsAsync = ref.watch(taskDetailsProvider(taskId));

    return taskDetailsAsync.when(
      data: (task) => task.when(
        success: (taskEntity) => Scaffold(
          appBar: AppBar(
            title: const Text('Task Details'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => EditTaskPage(task: taskEntity),
                    ),
                  );
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(12),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        taskEntity.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        taskEntity.description,
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Text(
                            'Completed:',
                            style: TextStyle(fontSize: 18),
                          ),
                          Checkbox(
                            value: taskEntity.completed,
                            onChanged: (value) async {
                              if (value != null) {
                                final updatedTask = taskEntity.copyWith(
                                  completed: value,
                                );
                                await ref
                                    .read(tasksProvider.notifier)
                                    .updateTask(updatedTask);
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        failure: (error) => Center(
          child: Text('Error: ${error.message}'), // Display error message
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Text('Error: ${error.toString()}'),
      ),
    );
  }
}

final taskDetailsProvider =
    FutureProvider.family<Result<TaskEntity, NetworkException>, int>(
      // Explicitly define NetworkException
      (ref, taskId) async {
        final getTaskDetails = ref.read(
          getTaskDetailsUseCaseProvider,
        ); // Use the use case provider
        return getTaskDetails(taskId);
      },
    );
