// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] == null ? '' : _string(json['id']),
      name: json['name'] == null ? '' : _string(json['name']),
      email: json['email'] == null ? '' : _string(json['email']),
      emailVerifiedAt: _nullableString(json['email_verified_at']),
      role: json['role'] == null ? '' : _string(json['role']),
      status: json['status'] == null ? '' : _string(json['status']),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'email_verified_at': instance.emailVerifiedAt,
      'role': instance.role,
      'status': instance.status,
    };
