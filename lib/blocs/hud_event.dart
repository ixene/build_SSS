import 'package:equatable/equatable.dart';
import '../models/data_item.dart';

abstract class HudEvent extends Equatable {
  const HudEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadData extends HudEvent {}

class ImportJsonData extends HudEvent {
  final String jsonString;
  
  const ImportJsonData(this.jsonString);
  
  @override
  List<Object?> get props => [jsonString];
}

class ExportJsonData extends HudEvent {}

class UpdateDataItem extends HudEvent {
  final DataItem item;
  
  const UpdateDataItem(this.item);
  
  @override
  List<Object?> get props => [item];
}

class ToggleRadialMenu extends HudEvent {}

class SelectMenuItem extends HudEvent {
  final int index;
  
  const SelectMenuItem(this.index);
  
  @override
  List<Object?> get props => [index];
}