import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/task_entity.dart';
import '../../../../core/network/network_exceptions.dart';

part 'tasks_state.freezed.dart';

@freezed
abstract class TasksState with _$TasksState {
  const factory TasksState.initial() = _Initial;
  const factory TasksState.loading() = _Loading;
  const factory TasksState.loaded({
    required List<TaskEntity> tasks,
    @Default([]) List<TaskEntity> filteredTasks,
    @Default('') String searchTerm,
  }) = _Loaded;
  const factory TasksState.error({required NetworkException error}) = _Error;
}
