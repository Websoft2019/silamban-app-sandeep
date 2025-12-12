// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Player _$PlayerFromJson(Map<String, dynamic> json) {
  return _Player.fromJson(json);
}

/// @nodoc
mixin _$Player {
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

  /// Serializes this Player to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Player
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlayerCopyWith<Player> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerCopyWith<$Res> {
  factory $PlayerCopyWith(Player value, $Res Function(Player) then) =
      _$PlayerCopyWithImpl<$Res, Player>;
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
class _$PlayerCopyWithImpl<$Res, $Val extends Player>
    implements $PlayerCopyWith<$Res> {
  _$PlayerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Player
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
abstract class _$$PlayerImplCopyWith<$Res> implements $PlayerCopyWith<$Res> {
  factory _$$PlayerImplCopyWith(
          _$PlayerImpl value, $Res Function(_$PlayerImpl) then) =
      __$$PlayerImplCopyWithImpl<$Res>;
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
class __$$PlayerImplCopyWithImpl<$Res>
    extends _$PlayerCopyWithImpl<$Res, _$PlayerImpl>
    implements _$$PlayerImplCopyWith<$Res> {
  __$$PlayerImplCopyWithImpl(
      _$PlayerImpl _value, $Res Function(_$PlayerImpl) _then)
      : super(_value, _then);

  /// Create a copy of Player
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
    return _then(_$PlayerImpl(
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
class _$PlayerImpl implements _Player {
  const _$PlayerImpl(
      {@JsonKey(fromJson: _string) this.name = '',
      @JsonKey(fromJson: _toInt) this.age = 0,
      @JsonKey(fromJson: _string) this.type = '',
      @JsonKey(fromJson: _string) this.id = '',
      @JsonKey(fromJson: _string) this.status = '',
      @JsonKey(fromJson: _string) this.gender = '',
      @JsonKey(fromJson: _nullableString) this.color,
      @JsonKey(fromJson: _toInt) this.round = 0});

  factory _$PlayerImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlayerImplFromJson(json);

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
    return 'Player(name: $name, age: $age, type: $type, id: $id, status: $status, gender: $gender, color: $color, round: $round)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerImpl &&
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

  /// Create a copy of Player
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerImplCopyWith<_$PlayerImpl> get copyWith =>
      __$$PlayerImplCopyWithImpl<_$PlayerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlayerImplToJson(
      this,
    );
  }
}

abstract class _Player implements Player {
  const factory _Player(
      {@JsonKey(fromJson: _string) final String name,
      @JsonKey(fromJson: _toInt) final int age,
      @JsonKey(fromJson: _string) final String type,
      @JsonKey(fromJson: _string) final String id,
      @JsonKey(fromJson: _string) final String status,
      @JsonKey(fromJson: _string) final String gender,
      @JsonKey(fromJson: _nullableString) final String? color,
      @JsonKey(fromJson: _toInt) final int round}) = _$PlayerImpl;

  factory _Player.fromJson(Map<String, dynamic> json) = _$PlayerImpl.fromJson;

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

  /// Create a copy of Player
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerImplCopyWith<_$PlayerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
