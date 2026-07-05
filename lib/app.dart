import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/hud_bloc.dart';
import 'blocs/hud_event.dart';
import 'widgets/radial_menu.dart';
import 'widgets/data_display.dart';
import 'widgets/hud_container.dart';
import 'widgets/text_form_row.dart';

class BuildSSSApp extends StatelessWidget {
  const BuildSSSApp({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Build SSS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        primaryColor: Colors.cyanAccent,
      ),
      home: BlocProvider(
        create: (context) => HudBloc()..add(LoadData()),
        child: const HUDScreen(),
      ),
    );
  }
}

class HUDScreen extends StatelessWidget {
  const HUDScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          CustomPaint(
            size: Size.infinite,
            painter: GridPainter(),
          ),
          
          // Scanline effect
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.cyanAccent.withOpacity(0.03),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          
          // Main content
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: HUDContainer(
                            title: 'DATA STREAM',
                            child: const DataDisplay(),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: HUDContainer(
                            title: 'CONTROLS',
                            child: _buildControls(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Radial menu overlay
          RadialMenu(
            items: [
              RadialMenuItem(
                icon: Icons.upload_file,
                label: 'IMPORT',
                color: Colors.orange,
                onTap: () => _handleImport(context),
              ),
              RadialMenuItem(
                icon: Icons.download,
                label: 'EXPORT',
                color: Colors.green,
                onTap: () => _handleExport(context),
              ),
              RadialMenuItem(
                icon: Icons.refresh,
                label: 'REFRESH',
                color: Colors.blue,
                onTap: () => _handleRefresh(context),
              ),
              RadialMenuItem(
                icon: Icons.settings,
                label: 'SETTINGS',
                color: Colors.purple,
                onTap: () => _handleSettings(context),
              ),
              RadialMenuItem(
                icon: Icons.add,
                label: 'ADD NEW',
                color: Colors.yellow,
                onTap: () => _handleAdd(context),
              ),
              RadialMenuItem(
                icon: Icons.delete,
                label: 'CLEAR',
                color: Colors.red,
                onTap: () => _handleClear(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        border: Border(
          bottom: BorderSide(
            color: Colors.cyanAccent.withOpacity(0.5),
            width: 2,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.cyanAccent.withOpacity(0.2),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.cyanAccent.withOpacity(0.2),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.cyanAccent),
            ),
            child: const Icon(
              Icons.construction,
              color: Colors.cyanAccent,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'BUILD SSS',
                style: TextStyle(
                  color: Colors.cyanAccent,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              Text(
                'INDUSTRIAL HUD SYSTEM',
                style: TextStyle(
                  color: Colors.cyanAccent.withOpacity(0.6),
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          const Spacer(),
          _buildStatusIndicator('SYSTEM', 'ONLINE', Colors.green),
          const SizedBox(width: 16),
          _buildStatusIndicator('NETWORK', 'CONNECTED', Colors.cyanAccent),
        ],
      ),
    );
  }
  
  Widget _buildStatusIndicator(String label, String status, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: color.withOpacity(0.6),
                  fontSize: 8,
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildControls(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormRow(
            label: 'TARGET ID:',
            initialValue: 'SSS-001',
            onChanged: (value) {},
          ),
          const SizedBox(height: 16),
          TextFormRow(
            label: 'PARAMETER:',
            initialValue: '100.0',
            keyboardType: TextInputType.number,
            onChanged: (value) {},
          ),
          const SizedBox(height: 24),
          _buildActionButton(
            'EXECUTE',
            Colors.cyanAccent,
            () {},
          ),
          const SizedBox(height: 12),
          _buildActionButton(
            'OPEN WHEEL',
            Colors.orangeAccent,
            () => context.read<HudBloc>().add(ToggleRadialMenu()),
          ),
        ],
      ),
    );
  }
  
  Widget _buildActionButton(String label, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withOpacity(0.15),
          foregroundColor: color,
          side: BorderSide(color: color, width: 1.5),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          elevation: 0,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
  
  void _handleImport(BuildContext context) {
    print('Import');
  }
  
  void _handleExport(BuildContext context) {
    print('Export');
  }
  
  void _handleRefresh(BuildContext context) {
    context.read<HudBloc>().add(LoadData());
  }
  
  void _handleSettings(BuildContext context) {
    print('Settings');
  }
  
  void _handleAdd(BuildContext context) {
    print('Add new');
  }
  
  void _handleClear(BuildContext context) {
    print('Clear');
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.03)
      ..strokeWidth = 1;
    
    const spacing = 40.0;
    
    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    
    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
    
    // Draw diagonal lines for HUD effect
    final diagonalPaint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.02)
      ..strokeWidth = 1;
    
    for (double i = -size.height; i < size.width; i += spacing * 2) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i + size.height, size.height),
        diagonalPaint,
      );
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
