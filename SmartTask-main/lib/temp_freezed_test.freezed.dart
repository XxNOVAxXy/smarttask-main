// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'temp_freezed_test.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TempFreezedTest {
  String get name => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $TempFreezedTestCopyWith<TempFreezedTest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TempFreezedTestCopyWith<$Res> {
  factory $TempFreezedTestCopyWith(
          TempFreezedTest value, $Res Function(TempFreezedTest) then) =
      _$TempFreezedTestCopyWithImpl<$Res, TempFreezedTest>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$TempFreezedTestCopyWithImpl<$Res, $Val extends TempFreezedTest>
    implements $TempFreezedTestCopyWith<$Res> {
  _$TempFreezedTestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TempFreezedTestImplCopyWith<$Res>
    implements $TempFreezedTestCopyWith<$Res> {
  factory _$$TempFreezedTestImplCopyWith(_$TempFreezedTestImpl value,
          $Res Function(_$TempFreezedTestImpl) then) =
      __$$TempFreezedTestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$TempFreezedTestImplCopyWithImpl<$Res>
    extends _$TempFreezedTestCopyWithImpl<$Res, _$TempFreezedTestImpl>
    implements _$$TempFreezedTestImplCopyWith<$Res> {
  __$$TempFreezedTestImplCopyWithImpl(
      _$TempFreezedTestImpl _value, $Res Function(_$TempFreezedTestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$TempFreezedTestImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$TempFreezedTestImpl implements _TempFreezedTest {
  const _$TempFreezedTestImpl({required this.name});

  @override
  final String name;

  @override
  String toString() {
    return 'TempFreezedTest(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TempFreezedTestImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TempFreezedTestImplCopyWith<_$TempFreezedTestImpl> get copyWith =>
      __$$TempFreezedTestImplCopyWithImpl<_$TempFreezedTestImpl>(
          this, _$identity);
}

abstract class _TempFreezedTest implements TempFreezedTest {
  const factory _TempFreezedTest({required final String name}) =
      _$TempFreezedTestImpl;

  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$TempFreezedTestImplCopyWith<_$TempFreezedTestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
