// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GroupModelImpl _$$GroupModelImplFromJson(Map<String, dynamic> json) =>
    _$GroupModelImpl(
      name: json['name'] == null ? '' : _string(json['name']),
      type: json['type'] == null ? '' : _string(json['type']),
      noOfPlayer: json['noofplayer'] == null ? '' : _string(json['noofplayer']),
      gameStatus:
          json['game_status'] == null ? '' : _string(json['game_status']),
      id: json['id'] == null ? '' : _string(json['id']),
    );

Map<String, dynamic> _$$GroupModelImplToJson(_$GroupModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.type,
      'noofplayer': instance.noOfPlayer,
      'game_status': instance.gameStatus,
      'id': instance.id,
    };
