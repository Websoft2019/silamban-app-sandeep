// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Group _$GroupFromJson(Map<String, dynamic> json) {
  return _Group.fromJson(json);
}

/// @nodoc
mixin _$Group {
  @JsonKey(fromJson: _string)
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'noofplayer', fromJson: _string)
  String get noOfPlayer => throw _privateConstructorUsedError;
  @JsonKey(name: 'game_status', fromJson: _string)
  String get gameStatus => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get id => throw _privateConstructorUsedError;

  /// Serializes this Group to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Group
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupCopyWith<Group> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupCopyWith<$Res> {
  factory $GroupCopyWith(Group value, $Res Function(Group) then) =
      _$GroupCopyWithImpl<$Res, Group>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: _string) String name,
      @JsonKey(fromJson: _string) String type,
      @JsonKey(name: 'noofplayer', fromJson: _string) String noOfPlayer,
      @JsonKey(name: 'game_status', fromJson: _string) String gameStatus,
      @JsonKey(fromJson: _string) String id});
}

/// @nodoc
class _$GroupCopyWithImpl<$Res, $Val extends Group>
    implements $GroupCopyWith<$Res> {
  _$GroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Group
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? noOfPlayer = null,
    Object? gameStatus = null,
    Object? id = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      noOfPlayer: null == noOfPlayer
          ? _value.noOfPlayer
          : noOfPlayer // ignore: cast_nullable_to_non_nullable
              as String,
      gameStatus: null == gameStatus
          ? _value.gameStatus
          : gameStatus // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GroupImplCopyWith<$Res> implements $GroupCopyWith<$Res> {
  factory _$$GroupImplCopyWith(
          _$GroupImpl value, $Res Function(_$GroupImpl) then) =
      __$$GroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: _string) String name,
      @JsonKey(fromJson: _string) String type,
      @JsonKey(name: 'noofplayer', fromJson: _string) String noOfPlayer,
      @JsonKey(name: 'game_status', fromJson: _string) String gameStatus,
      @JsonKey(fromJson: _string) String id});
}

/// @nodoc
class __$$GroupImplCopyWithImpl<$Res>
    extends _$GroupCopyWithImpl<$Res, _$GroupImpl>
    implements _$$GroupImplCopyWith<$Res> {
  __$$GroupImplCopyWithImpl(
      _$GroupImpl _value, $Res Function(_$GroupImpl) _then)
      : super(_value, _then);

  /// Create a copy of Group
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? type = null,
    Object? noOfPlayer = null,
    Object? gameStatus = null,
    Object? id = null,
  }) {
    return _then(_$GroupImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      noOfPlayer: null == noOfPlayer
          ? _value.noOfPlayer
          : noOfPlayer // ignore: cast_nullable_to_non_nullable
              as String,
      gameStatus: null == gameStatus
          ? _value.gameStatus
          : gameStatus // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupImpl implements _Group {
  const _$GroupImpl(
      {@JsonKey(fromJson: _string) this.name = '',
      @JsonKey(fromJson: _string) this.type = '',
      @JsonKey(name: 'noofplayer', fromJson: _string) this.noOfPlayer = '',
      @JsonKey(name: 'game_status', fromJson: _string) this.gameStatus = '',
      @JsonKey(fromJson: _string) this.id = ''});

  factory _$GroupImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupImplFromJson(json);

  @override
  @JsonKey(fromJson: _string)
  final String name;
  @override
  @JsonKey(fromJson: _string)
  final String type;
  @override
  @JsonKey(name: 'noofplayer', fromJson: _string)
  final String noOfPlayer;
  @override
  @JsonKey(name: 'game_status', fromJson: _string)
  final String gameStatus;
  @override
  @JsonKey(fromJson: _string)
  final String id;

  @override
  String toString() {
    return 'Group(name: $name, type: $type, noOfPlayer: $noOfPlayer, gameStatus: $gameStatus, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.noOfPlayer, noOfPlayer) ||
                other.noOfPlayer == noOfPlayer) &&
            (identical(other.gameStatus, gameStatus) ||
                other.gameStatus == gameStatus) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, type, noOfPlayer, gameStatus, id);

  /// Create a copy of Group
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupImplCopyWith<_$GroupImpl> get copyWith =>
      __$$GroupImplCopyWithImpl<_$GroupImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupImplToJson(
      this,
    );
  }
}

abstract class _Group implements Group {
  const factory _Group(
      {@JsonKey(fromJson: _string) final String name,
      @JsonKey(fromJson: _string) final String type,
      @JsonKey(name: 'noofplayer', fromJson: _string) final String noOfPlayer,
      @JsonKey(name: 'game_status', fromJson: _string) final String gameStatus,
      @JsonKey(fromJson: _string) final String id}) = _$GroupImpl;

  factory _Group.fromJson(Map<String, dynamic> json) = _$GroupImpl.fromJson;

  @override
  @JsonKey(fromJson: _string)
  String get name;
  @override
  @JsonKey(fromJson: _string)
  String get type;
  @override
  @JsonKey(name: 'noofplayer', fromJson: _string)
  String get noOfPlayer;
  @override
  @JsonKey(name: 'game_status', fromJson: _string)
  String get gameStatus;
  @override
  @JsonKey(fromJson: _string)
  String get id;

  /// Create a copy of Group
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupImplCopyWith<_$GroupImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
