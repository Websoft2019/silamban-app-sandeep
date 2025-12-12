// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CampaignImpl _$$CampaignImplFromJson(Map<String, dynamic> json) =>
    _$CampaignImpl(
      title: json['title'] == null ? '' : _string(json['title']),
      type: json['type'] == null ? '' : _string(json['type']),
      venue: json['venue'] == null ? '' : _string(json['venue']),
      time: json['time'] == null ? '' : _string(json['time']),
      banner: json['banner'] == null ? '' : _string(json['banner']),
      id: json['id'] == null ? '' : _string(json['id']),
      date: json['date'] == null ? '' : _string(json['date']),
    );

Map<String, dynamic> _$$CampaignImplToJson(_$CampaignImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'type': instance.type,
      'venue': instance.venue,
      'time': instance.time,
      'banner': instance.banner,
      'id': instance.id,
      'date': instance.date,
    };
