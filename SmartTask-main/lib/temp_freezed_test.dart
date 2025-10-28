import 'package:freezed_annotation/freezed_annotation.dart';

part 'temp_freezed_test.freezed.dart';

@freezed
class TempFreezedTest with _$TempFreezedTest {
  const factory TempFreezedTest({
    required String name,
  }) = _TempFreezedTest;
}
