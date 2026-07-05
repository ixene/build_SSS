import 'package:json_annotation/json_annotation.dart';

part 'data_item.g.dart';

@JsonSerializable()
class DataItem {
  final String id;
  final String name;
  final double value;
  final DateTime timestamp;
  
  const DataItem({
    required this.id,
    required this.name,
    required this.value,
    required this.timestamp,
  });
  
  factory DataItem.fromJson(Map<String, dynamic> json) => 
      _$DataItemFromJson(json);
  
  Map<String, dynamic> toJson() => _$DataItemToJson(this);
  
  DataItem copyWith({
    String? id,
    String? name,
    double? value,
    DateTime? timestamp,
  }) {
    return DataItem(
      id: id ?? this.id,
      name: name ?? this.name,
      value: value ?? this.value,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}