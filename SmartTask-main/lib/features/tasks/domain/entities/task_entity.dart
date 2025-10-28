import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'task_entity.freezed.dart';
part 'task_entity.g.dart';

@HiveType(typeId: 0)
@freezed
class TaskEntity with _$TaskEntity {
  const factory TaskEntity({
    @HiveField(0) required int id,
    @HiveField(1) required String title,
    @HiveField(2) required String description,
    @HiveField(3) required bool completed,
  }) = _TaskEntity;
}
