// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlayerImpl _$$PlayerImplFromJson(Map<String, dynamic> json) => _$PlayerImpl(
      name: json['name'] == null ? '' : _string(json['name']),
      age: json['age'] == null ? 0 : _toInt(json['age']),
      type: json['type'] == null ? '' : _string(json['type']),
      id: json['id'] == null ? '' : _string(json['id']),
      status: json['status'] == null ? '' : _string(json['status']),
      gender: json['gender'] == null ? '' : _string(json['gender']),
      color: _nullableString(json['color']),
      round: json['round'] == null ? 0 : _toInt(json['round']),
    );

Map<String, dynamic> _$$PlayerImplToJson(_$PlayerImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'age': instance.age,
      'type': instance.type,
      'id': instance.id,
      'status': instance.status,
      'gender': instance.gender,
      'color': instance.color,
      'round': instance.round,
    };
