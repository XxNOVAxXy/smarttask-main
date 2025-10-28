import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/core/network/dio_client.dart';
import 'package:smart_task_manager/features/tasks/data/datasources/task_local_data_source.dart'; // Import local data source
import 'package:smart_task_manager/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:smart_task_manager/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

final dioClientProvider = Provider<DioClient>((ref) => DioClient());

final tasksRemoteDataSourceProvider = Provider<TasksRemoteDataSource>(
  (ref) => TasksRemoteDataSource(),
);

final tasksLocalDataSourceProvider = Provider<TaskLocalDataSource>(
  (ref) => TaskLocalDataSourceImpl(),
);

final tasksRepositoryProvider = Provider<TasksRepository>(
  (ref) => TasksRepositoryImpl(
    ref.read(tasksRemoteDataSourceProvider),
    ref.read(tasksLocalDataSourceProvider),
  ),
);
