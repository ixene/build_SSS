import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/hud_bloc.dart';
import '../blocs/hud_state.dart';
import '../models/data_item.dart';

class DataDisplay extends StatelessWidget {
  const DataDisplay({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HudBloc, HudState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.cyanAccent,
            ),
          );
        }
        
        if (state.error != null) {
          return Center(
            child: Text(
              'Error: ${state.error}',
              style: const TextStyle(color: Colors.redAccent),
            ),
          );
        }
        
        if (state.items.isEmpty) {
          return const Center(
            child: Text(
              'No data loaded',
              style: TextStyle(color: Colors.white54),
            ),
          );
        }
        
        return ListView.builder(
          itemCount: state.items.length,
          itemBuilder: (context, index) {
            final item = state.items[index];
            return _buildDataCard(context, item);
          },
        );
      },
    );
  }
  
  Widget _buildDataCard(BuildContext context, DataItem item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: Colors.cyanAccent, width: 1),
      ),
      child: ListTile(
        leading: Container(
          width: 12,
          height: 12,
          decoration: const BoxDecoration(
            color: Colors.cyanAccent,
            shape: BoxShape.circle,
          ),
        ),
        title: Text(
          item.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          'ID: ${item.id}',
          style: const TextStyle(color: Colors.white54),
        ),
        trailing: Text(
          item.value.toStringAsFixed(2),
          style: const TextStyle(
            color: Colors.cyanAccent,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}