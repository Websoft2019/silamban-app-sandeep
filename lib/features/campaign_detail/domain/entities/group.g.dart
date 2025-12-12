// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GroupImpl _$$GroupImplFromJson(Map<String, dynamic> json) => _$GroupImpl(
      name: json['name'] == null ? '' : _string(json['name']),
      type: json['type'] == null ? '' : _string(json['type']),
      noOfPlayer: json['noofplayer'] == null ? '' : _string(json['noofplayer']),
      gameStatus:
          json['game_status'] == null ? '' : _string(json['game_status']),
      id: json['id'] == null ? '' : _string(json['id']),
    );

Map<String, dynamic> _$$GroupImplToJson(_$GroupImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.type,
      'noofplayer': instance.noOfPlayer,
      'game_status': instance.gameStatus,
      'id': instance.id,
    };
