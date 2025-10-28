import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:smart_task_manager/features/tasks/presentation/providers/tasks_provider.dart';
import 'package:smart_task_manager/features/tasks/presentation/widgets/task_form.dart';

class EditTaskPage extends ConsumerStatefulWidget {
  final TaskEntity task;

  const EditTaskPage({required this.task, super.key});

  @override
  ConsumerState<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends ConsumerState<EditTaskPage> {
  bool _isLoading = false;

  Future<void> _submitForm(
      String title, String description, bool completed) async {
    setState(() => _isLoading = true);

    final updatedTask = widget.task.copyWith(
      title: title,
      description: description,
      completed: completed,
    );

    try {
      // Call the update method from the provider
      final result = await ref
          .read(tasksProvider.notifier)
          .updateTask(updatedTask);

      result.when(
        success: (_) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('✅ ¡Tarea actualizada con éxito!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.of(context).pop(); // Go back to TaskDetailsPage
          }
        },
        failure: (NetworkException error) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '❌ ${error.message}',
                ), // Display the error message
                backgroundColor: Colors.red,
              ),
            );
          }
        },
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('Editar Tarea'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: TaskForm(
            initialTask: widget.task,
            initialCompleted: widget.task.completed,
            onSubmit: _submitForm,
            isLoading: _isLoading,
            submitButtonText: 'Guardar Cambios',
          ),
        ),
      ),
    );
  }
}
