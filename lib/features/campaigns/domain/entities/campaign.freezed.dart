// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'campaign.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Campaign _$CampaignFromJson(Map<String, dynamic> json) {
  return _Campaign.fromJson(json);
}

/// @nodoc
mixin _$Campaign {
  @JsonKey(fromJson: _string)
  String get title => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get type => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get venue => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get time => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get banner => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _string)
  String get date => throw _privateConstructorUsedError;

  /// Serializes this Campaign to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Campaign
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CampaignCopyWith<Campaign> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CampaignCopyWith<$Res> {
  factory $CampaignCopyWith(Campaign value, $Res Function(Campaign) then) =
      _$CampaignCopyWithImpl<$Res, Campaign>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: _string) String title,
      @JsonKey(fromJson: _string) String type,
      @JsonKey(fromJson: _string) String venue,
      @JsonKey(fromJson: _string) String time,
      @JsonKey(fromJson: _string) String banner,
      @JsonKey(fromJson: _string) String id,
      @JsonKey(fromJson: _string) String date});
}

/// @nodoc
class _$CampaignCopyWithImpl<$Res, $Val extends Campaign>
    implements $CampaignCopyWith<$Res> {
  _$CampaignCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Campaign
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? type = null,
    Object? venue = null,
    Object? time = null,
    Object? banner = null,
    Object? id = null,
    Object? date = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      venue: null == venue
          ? _value.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      banner: null == banner
          ? _value.banner
          : banner // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CampaignImplCopyWith<$Res>
    implements $CampaignCopyWith<$Res> {
  factory _$$CampaignImplCopyWith(
          _$CampaignImpl value, $Res Function(_$CampaignImpl) then) =
      __$$CampaignImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: _string) String title,
      @JsonKey(fromJson: _string) String type,
      @JsonKey(fromJson: _string) String venue,
      @JsonKey(fromJson: _string) String time,
      @JsonKey(fromJson: _string) String banner,
      @JsonKey(fromJson: _string) String id,
      @JsonKey(fromJson: _string) String date});
}

/// @nodoc
class __$$CampaignImplCopyWithImpl<$Res>
    extends _$CampaignCopyWithImpl<$Res, _$CampaignImpl>
    implements _$$CampaignImplCopyWith<$Res> {
  __$$CampaignImplCopyWithImpl(
      _$CampaignImpl _value, $Res Function(_$CampaignImpl) _then)
      : super(_value, _then);

  /// Create a copy of Campaign
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? type = null,
    Object? venue = null,
    Object? time = null,
    Object? banner = null,
    Object? id = null,
    Object? date = null,
  }) {
    return _then(_$CampaignImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      venue: null == venue
          ? _value.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as String,
      time: null == time
          ? _value.time
          : time // ignore: cast_nullable_to_non_nullable
              as String,
      banner: null == banner
          ? _value.banner
          : banner // ignore: cast_nullable_to_non_nullable
              as String,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CampaignImpl implements _Campaign {
  const _$CampaignImpl(
      {@JsonKey(fromJson: _string) this.title = '',
      @JsonKey(fromJson: _string) this.type = '',
      @JsonKey(fromJson: _string) this.venue = '',
      @JsonKey(fromJson: _string) this.time = '',
      @JsonKey(fromJson: _string) this.banner = '',
      @JsonKey(fromJson: _string) this.id = '',
      @JsonKey(fromJson: _string) this.date = ''});

  factory _$CampaignImpl.fromJson(Map<String, dynamic> json) =>
      _$$CampaignImplFromJson(json);

  @override
  @JsonKey(fromJson: _string)
  final String title;
  @override
  @JsonKey(fromJson: _string)
  final String type;
  @override
  @JsonKey(fromJson: _string)
  final String venue;
  @override
  @JsonKey(fromJson: _string)
  final String time;
  @override
  @JsonKey(fromJson: _string)
  final String banner;
  @override
  @JsonKey(fromJson: _string)
  final String id;
  @override
  @JsonKey(fromJson: _string)
  final String date;

  @override
  String toString() {
    return 'Campaign(title: $title, type: $type, venue: $venue, time: $time, banner: $banner, id: $id, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CampaignImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.venue, venue) || other.venue == venue) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.banner, banner) || other.banner == banner) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, title, type, venue, time, banner, id, date);

  /// Create a copy of Campaign
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CampaignImplCopyWith<_$CampaignImpl> get copyWith =>
      __$$CampaignImplCopyWithImpl<_$CampaignImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CampaignImplToJson(
      this,
    );
  }
}

abstract class _Campaign implements Campaign {
  const factory _Campaign(
      {@JsonKey(fromJson: _string) final String title,
      @JsonKey(fromJson: _string) final String type,
      @JsonKey(fromJson: _string) final String venue,
      @JsonKey(fromJson: _string) final String time,
      @JsonKey(fromJson: _string) final String banner,
      @JsonKey(fromJson: _string) final String id,
      @JsonKey(fromJson: _string) final String date}) = _$CampaignImpl;

  factory _Campaign.fromJson(Map<String, dynamic> json) =
      _$CampaignImpl.fromJson;

  @override
  @JsonKey(fromJson: _string)
  String get title;
  @override
  @JsonKey(fromJson: _string)
  String get type;
  @override
  @JsonKey(fromJson: _string)
  String get venue;
  @override
  @JsonKey(fromJson: _string)
  String get time;
  @override
  @JsonKey(fromJson: _string)
  String get banner;
  @override
  @JsonKey(fromJson: _string)
  String get id;
  @override
  @JsonKey(fromJson: _string)
  String get date;

  /// Create a copy of Campaign
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CampaignImplCopyWith<_$CampaignImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
