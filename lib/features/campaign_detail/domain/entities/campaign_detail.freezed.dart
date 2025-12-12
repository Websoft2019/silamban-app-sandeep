// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CampaignDetail {
  Campaign get campaign => throw _privateConstructorUsedError;
  List<Group> get groups => throw _privateConstructorUsedError;

  /// Create a copy of CampaignDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CampaignDetailCopyWith<CampaignDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CampaignDetailCopyWith<$Res> {
  factory $CampaignDetailCopyWith(
          CampaignDetail value, $Res Function(CampaignDetail) then) =
      _$CampaignDetailCopyWithImpl<$Res, CampaignDetail>;
  @useResult
  $Res call({Campaign campaign, List<Group> groups});

  $CampaignCopyWith<$Res> get campaign;
}

/// @nodoc
class _$CampaignDetailCopyWithImpl<$Res, $Val extends CampaignDetail>
    implements $CampaignDetailCopyWith<$Res> {
  _$CampaignDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CampaignDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? campaign = null,
    Object? groups = null,
  }) {
    return _then(_value.copyWith(
      campaign: null == campaign
          ? _value.campaign
          : campaign // ignore: cast_nullable_to_non_nullable
              as Campaign,
      groups: null == groups
          ? _value.groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<Group>,
    ) as $Val);
  }

  /// Create a copy of CampaignDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CampaignCopyWith<$Res> get campaign {
    return $CampaignCopyWith<$Res>(_value.campaign, (value) {
      return _then(_value.copyWith(campaign: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CampaignDetailImplCopyWith<$Res>
    implements $CampaignDetailCopyWith<$Res> {
  factory _$$CampaignDetailImplCopyWith(_$CampaignDetailImpl value,
          $Res Function(_$CampaignDetailImpl) then) =
      __$$CampaignDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Campaign campaign, List<Group> groups});

  @override
  $CampaignCopyWith<$Res> get campaign;
}

/// @nodoc
class __$$CampaignDetailImplCopyWithImpl<$Res>
    extends _$CampaignDetailCopyWithImpl<$Res, _$CampaignDetailImpl>
    implements _$$CampaignDetailImplCopyWith<$Res> {
  __$$CampaignDetailImplCopyWithImpl(
      _$CampaignDetailImpl _value, $Res Function(_$CampaignDetailImpl) _then)
      : super(_value, _then);

  /// Create a copy of CampaignDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? campaign = null,
    Object? groups = null,
  }) {
    return _then(_$CampaignDetailImpl(
      campaign: null == campaign
          ? _value.campaign
          : campaign // ignore: cast_nullable_to_non_nullable
              as Campaign,
      groups: null == groups
          ? _value._groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<Group>,
    ));
  }
}

/// @nodoc

class _$CampaignDetailImpl implements _CampaignDetail {
  const _$CampaignDetailImpl(
      {required this.campaign, required final List<Group> groups})
      : _groups = groups;

  @override
  final Campaign campaign;
  final List<Group> _groups;
  @override
  List<Group> get groups {
    if (_groups is EqualUnmodifiableListView) return _groups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_groups);
  }

  @override
  String toString() {
    return 'CampaignDetail(campaign: $campaign, groups: $groups)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CampaignDetailImpl &&
            (identical(other.campaign, campaign) ||
                other.campaign == campaign) &&
            const DeepCollectionEquality().equals(other._groups, _groups));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, campaign, const DeepCollectionEquality().hash(_groups));

  /// Create a copy of CampaignDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CampaignDetailImplCopyWith<_$CampaignDetailImpl> get copyWith =>
      __$$CampaignDetailImplCopyWithImpl<_$CampaignDetailImpl>(
          this, _$identity);
}

abstract class _CampaignDetail implements CampaignDetail {
  const factory _CampaignDetail(
      {required final Campaign campaign,
      required final List<Group> groups}) = _$CampaignDetailImpl;

  @override
  Campaign get campaign;
  @override
  List<Group> get groups;

  /// Create a copy of CampaignDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CampaignDetailImplCopyWith<_$CampaignDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
