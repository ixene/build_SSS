import 'dart:convert';
import '../models/data_item.dart';

class JsonHandler {
  Future<List<DataItem>> parseJson(String jsonString) async {
    final dynamic decoded = jsonDecode(jsonString);
    
    late final List<dynamic> dataList;
    
    if (decoded is List) {
      dataList = decoded;
    } else if (decoded is Map<String, dynamic>) {
      const possibleKeys = ['data', 'items', 'records', 'results'];
      
      bool found = false;
      for (final key in possibleKeys) {
        if (decoded[key] is List) {
          dataList = decoded[key] as List;
          found = true;
          break;
        }
      }
      
      if (!found) {
        dataList = [decoded];
      }
    } else {
      throw FormatException('JSON must be array or object');
    }
    
    return dataList
        .cast<Map<String, dynamic>>()
        .map((json) => DataItem.fromJson(json))
        .toList();
  }
  
  String exportToJson(List<DataItem> items) {
    final List<Map<String, dynamic>> jsonList = 
        items.map((item) => item.toJson()).toList();
    return const JsonEncoder.withIndent('  ').convert(jsonList);
  }
}
