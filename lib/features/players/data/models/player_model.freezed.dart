// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlayerModel _$PlayerModelFromJson(Map<String, dynamic> json) {
  return _PlayerModel.fromJson(json);
}

/// @nodoc
mixin _$PlayerModel {
  @JsonKey(fromJson: _string)
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get age => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get type => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get gender => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableString)
  String? get color => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _toInt)
  int get round => throw _privateConstructorUsedError;

  /// Serializes this PlayerModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlayerModelCopyWith<PlayerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerModelCopyWith<$Res> {
  factory $PlayerModelCopyWith(
          PlayerModel value, $Res Function(PlayerModel) then) =
      _$PlayerModelCopyWithImpl<$Res, PlayerModel>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: _string) String name,
      @JsonKey(fromJson: _toInt) int age,
      @JsonKey(fromJson: _string) String type,
      @JsonKey(fromJson: _string) String id,
      @JsonKey(fromJson: _string) String status,
      @JsonKey(fromJson: _string) String gender,
      @JsonKey(fromJson: _nullableString) String? color,
      @JsonKey(fromJson: _toInt) int round});
}

/// @nodoc
class _$PlayerModelCopyWithImpl<$Res, $Val extends PlayerModel>
    implements $PlayerModelCopyWith<$Res> {
  _$PlayerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? age = null,
    Object? type = null,
    Object? id = null,
    Object? status = null,
    Object? gender = null,
    Object? color = freezed,
    Object? round = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      round: null == round
          ? _value.round
          : round // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlayerModelImplCopyWith<$Res>
    implements $PlayerModelCopyWith<$Res> {
  factory _$$PlayerModelImplCopyWith(
          _$PlayerModelImpl value, $Res Function(_$PlayerModelImpl) then) =
      __$$PlayerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: _string) String name,
      @JsonKey(fromJson: _toInt) int age,
      @JsonKey(fromJson: _string) String type,
      @JsonKey(fromJson: _string) String id,
      @JsonKey(fromJson: _string) String status,
      @JsonKey(fromJson: _string) String gender,
      @JsonKey(fromJson: _nullableString) String? color,
      @JsonKey(fromJson: _toInt) int round});
}

/// @nodoc
class __$$PlayerModelImplCopyWithImpl<$Res>
    extends _$PlayerModelCopyWithImpl<$Res, _$PlayerModelImpl>
    implements _$$PlayerModelImplCopyWith<$Res> {
  __$$PlayerModelImplCopyWithImpl(
      _$PlayerModelImpl _value, $Res Function(_$PlayerModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? age = null,
    Object? type = null,
    Object? id = null,
    Object? status = null,
    Object? gender = null,
    Object? color = freezed,
    Object? round = null,
  }) {
    return _then(_$PlayerModelImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      round: null == round
          ? _value.round
          : round // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlayerModelImpl implements _PlayerModel {
  const _$PlayerModelImpl(
      {@JsonKey(fromJson: _string) this.name = '',
      @JsonKey(fromJson: _toInt) this.age = 0,
      @JsonKey(fromJson: _string) this.type = '',
      @JsonKey(fromJson: _string) this.id = '',
      @JsonKey(fromJson: _string) this.status = '',
      @JsonKey(fromJson: _string) this.gender = '',
      @JsonKey(fromJson: _nullableString) this.color,
      @JsonKey(fromJson: _toInt) this.round = 0});

  factory _$PlayerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlayerModelImplFromJson(json);

  @override
  @JsonKey(fromJson: _string)
  final String name;
  @override
  @JsonKey(fromJson: _toInt)
  final int age;
  @override
  @JsonKey(fromJson: _string)
  final String type;
  @override
  @JsonKey(fromJson: _string)
  final String id;
  @override
  @JsonKey(fromJson: _string)
  final String status;
  @override
  @JsonKey(fromJson: _string)
  final String gender;
  @override
  @JsonKey(fromJson: _nullableString)
  final String? color;
  @override
  @JsonKey(fromJson: _toInt)
  final int round;

  @override
  String toString() {
    return 'PlayerModel(name: $name, age: $age, type: $type, id: $id, status: $status, gender: $gender, color: $color, round: $round)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerModelImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.round, round) || other.round == round));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, name, age, type, id, status, gender, color, round);

  /// Create a copy of PlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerModelImplCopyWith<_$PlayerModelImpl> get copyWith =>
      __$$PlayerModelImplCopyWithImpl<_$PlayerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlayerModelImplToJson(
      this,
    );
  }
}

abstract class _PlayerModel implements PlayerModel {
  const factory _PlayerModel(
      {@JsonKey(fromJson: _string) final String name,
      @JsonKey(fromJson: _toInt) final int age,
      @JsonKey(fromJson: _string) final String type,
      @JsonKey(fromJson: _string) final String id,
      @JsonKey(fromJson: _string) final String status,
      @JsonKey(fromJson: _string) final String gender,
      @JsonKey(fromJson: _nullableString) final String? color,
      @JsonKey(fromJson: _toInt) final int round}) = _$PlayerModelImpl;

  factory _PlayerModel.fromJson(Map<String, dynamic> json) =
      _$PlayerModelImpl.fromJson;

  @override
  @JsonKey(fromJson: _string)
  String get name;
  @override
  @JsonKey(fromJson: _toInt)
  int get age;
  @override
  @JsonKey(fromJson: _string)
  String get type;
  @override
  @JsonKey(fromJson: _string)
  String get id;
  @override
  @JsonKey(fromJson: _string)
  String get status;
  @override
  @JsonKey(fromJson: _string)
  String get gender;
  @override
  @JsonKey(fromJson: _nullableString)
  String? get color;
  @override
  @JsonKey(fromJson: _toInt)
  int get round;

  /// Create a copy of PlayerModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerModelImplCopyWith<_$PlayerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
