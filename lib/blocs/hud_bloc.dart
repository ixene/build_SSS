import 'package:flutter_bloc/flutter_bloc.dart';
import 'hud_event.dart';
import 'hud_state.dart';
import '../utils/json_handler.dart';

class HudBloc extends Bloc<HudEvent, HudState> {
  final JsonHandler _jsonHandler = JsonHandler();
  
  HudBloc() : super(const HudState()) {
    on<LoadData>(_onLoadData);
    on<ImportJsonData>(_onImportJsonData);
    on<ExportJsonData>(_onExportJsonData);
    on<UpdateDataItem>(_onUpdateDataItem);
    on<ToggleRadialMenu>(_onToggleRadialMenu);
    on<SelectMenuItem>(_onSelectMenuItem);
  }
  
  Future<void> _onLoadData(LoadData event, Emitter<HudState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    
    try {
      // Simulate data load
      await Future.delayed(const Duration(milliseconds: 500));
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
  
  Future<void> _onImportJsonData(
    ImportJsonData event, 
    Emitter<HudState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    
    try {
      final items = await _jsonHandler.parseJson(event.jsonString);
      emit(state.copyWith(items: items, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: 'Import failed: $e'));
    }
  }
  
  Future<void> _onExportJsonData(
    ExportJsonData event, 
    Emitter<HudState> emit,
  ) async {
    try {
      final jsonString = _jsonHandler.exportToJson(state.items);
      // Handle export (save to file, etc.)
      print('Exported: $jsonString');
    } catch (e) {
      emit(state.copyWith(error: 'Export failed: $e'));
    }
  }
  
  void _onUpdateDataItem(
    UpdateDataItem event, 
    Emitter<HudState> emit,
  ) {
    final updatedItems = state.items.map((item) {
      return item.id == event.item.id ? event.item : item;
    }).toList();
    
    emit(state.copyWith(items: updatedItems));
  }
  
  void _onToggleRadialMenu(
    ToggleRadialMenu event, 
    Emitter<HudState> emit,
  ) {
    emit(state.copyWith(isRadialMenuOpen: !state.isRadialMenuOpen));
  }
  
  void _onSelectMenuItem(
    SelectMenuItem event, 
    Emitter<HudState> emit,
  ) {
    emit(state.copyWith(selectedMenuIndex: event.index));
  }
}