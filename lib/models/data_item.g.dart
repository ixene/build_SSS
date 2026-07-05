// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_item.dart';

DataItem _$DataItemFromJson(Map<String, dynamic> json) => DataItem(
      id: json['id'] as String,
      name: json['name'] as String,
      value: (json['value'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$DataItemToJson(DataItem instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'value': instance.value,
      'timestamp': instance.timestamp.toIso8601String(),
    };