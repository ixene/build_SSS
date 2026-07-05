import 'package:equatable/equatable.dart';
import '../models/data_item.dart';

class HudState extends Equatable {
  final List<DataItem> items;
  final bool isLoading;
  final String? error;
  final bool isRadialMenuOpen;
  final int selectedMenuIndex;
  
  const HudState({
    this.items = const [],
    this.isLoading = false,
    this.error,
    this.isRadialMenuOpen = false,
    this.selectedMenuIndex = -1,
  });
  
  HudState copyWith({
    List<DataItem>? items,
    bool? isLoading,
    String? error,
    bool? isRadialMenuOpen,
    int? selectedMenuIndex,
  }) {
    return HudState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isRadialMenuOpen: isRadialMenuOpen ?? this.isRadialMenuOpen,
      selectedMenuIndex: selectedMenuIndex ?? this.selectedMenuIndex,
    );
  }
  
  @override
  List<Object?> get props => [
        items, 
        isLoading, 
        error, 
        isRadialMenuOpen, 
        selectedMenuIndex,
      ];
}