import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/hud_bloc.dart';
import '../blocs/hud_event.dart';
import '../blocs/hud_state.dart';

class RadialMenu extends StatefulWidget {
  final List<RadialMenuItem> items;
  
  const RadialMenu({Key? key, required this.items}) : super(key: key);
  
  @override
  State<RadialMenu> createState() => _RadialMenuState();
}

class _RadialMenuState extends State<RadialMenu> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int? hoveredIndex;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 300));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HudBloc, HudState>(
      listener: (context, state) {
        if (state.isRadialMenuOpen) {
          _controller.forward();
        } else {
          _controller.reverse();
        }
      },
      builder: (context, state) {
        if (!state.isRadialMenuOpen && _controller.value == 0) {
          return _buildTrigger(context);
        }
        return Stack(
          children: [
            GestureDetector(
              onTap: () => context.read<HudBloc>().add(ToggleRadialMenu()),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) => Container(
                  color: Colors.black.withOpacity(0.7 * _controller.value),
                ),
              ),
            ),
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final scale = CurvedAnimation(parent: _controller, curve: Curves.easeOutBack).value;
                  return Transform.scale(scale: scale, child: child);
                },
                child: _buildWheel(context, state),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTrigger(BuildContext context) {
    return Positioned(
      bottom: 40,
      right: 40,
      child: GestureDetector(
        onTap: () => context.read<HudBloc>().add(ToggleRadialMenu()),
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.black87,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.cyanAccent, width: 3),
            boxShadow: [BoxShadow(color: Colors.cyanAccent.withOpacity(0.5), blurRadius: 20, spreadRadius: 5)],
          ),
          child: Icon(Icons.menu, color: Colors.cyanAccent, size: 35),
        ),
      ),
    );
  }

  Widget _buildWheel(BuildContext context, HudState state) {
    final size = 400.0;
    final count = widget.items.length;
    final anglePer = (2 * math.pi) / count;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (int i = 0; i < count; i++) _buildSegment(i, count, anglePer, size, state),
          for (int i = 0; i < count; i++) _buildIcon(i, count, anglePer, size),
          _buildCenter(state),
          Positioned(
            bottom: 0,
            child: GestureDetector(
              onTap: () => context.read<HudBloc>().add(ToggleRadialMenu()),
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.redAccent.withOpacity(0.8),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(Icons.close, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegment(int index, int count, double anglePer, double size, HudState state) {
    final start = index * anglePer - math.pi / 2;
    final end = start + anglePer;
    final isHover = hoveredIndex == index;
    final isSel = state.selectedMenuIndex == index;

    return GestureDetector(
      onTap: () {
        widget.items[index].onTap();
        context.read<HudBloc>().add(SelectMenuItem(index));
        Future.delayed(Duration(milliseconds: 150), () {
          context.read<HudBloc>().add(ToggleRadialMenu());
        });
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => hoveredIndex = index),
        onExit: (_) => setState(() => hoveredIndex = null),
        child: CustomPaint(
          size: Size(size, size),
          painter: SegmentPainter(start, end, isHover, isSel, widget.items[index].color),
        ),
      ),
    );
  }

  Widget _buildIcon(int index, int count, double anglePer, double size) {
    final angle = index * anglePer - math.pi / 2 + anglePer / 2;
    final r = size * 0.35;
    final x = size / 2 + r * math.cos(angle) - 20;
    final y = size / 2 + r * math.sin(angle) - 20;

    return Positioned(
      left: x,
      top: y,
      child: AnimatedScale(
        scale: hoveredIndex == index ? 1.3 : 1.0,
        duration: Duration(milliseconds: 150),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black87,
            shape: BoxShape.circle,
            border: Border.all(color: hoveredIndex == index ? Colors.white : Colors.cyanAccent, width: 2),
          ),
          child: Icon(widget.items[index].icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildCenter(HudState state) {
    final sel = hoveredIndex ?? state.selectedMenuIndex;
    final hasSel = sel >= 0 && sel < widget.items.length;

    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.black87,
        shape: BoxShape.circle,
        border: Border.all(color: hasSel ? Colors.cyanAccent : Colors.white30, width: 3),
        boxShadow: [BoxShadow(color: (hasSel ? Colors.cyanAccent : Colors.white).withOpacity(0.3), blurRadius: 20, spreadRadius: 5)],
      ),
      child: Center(
        child: hasSel
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(widget.items[sel].icon, color: Colors.cyanAccent, size: 40),
                  SizedBox(height: 8),
                  Text(widget.items[sel].label, style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              )
            : Text('SELECT', style: TextStyle(color: Colors.white54, fontSize: 14, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class SegmentPainter extends CustomPainter {
  final double startAngle, endAngle;
  final bool isHovered, isSelected;
  final Color color;

  SegmentPainter(this.startAngle, this.endAngle, this.isHovered, this.isSelected, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final outer = size.width / 2 - 10;
    final inner = size.width * 0.15;

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = isHovered ? color.withOpacity(0.8) : isSelected ? color.withOpacity(0.6) : color.withOpacity(0.3);

    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = isHovered ? 3 : 2
      ..color = isHovered ? Colors.white : Colors.cyanAccent;

    final path = Path()
      ..moveTo(c.dx + inner * math.cos(startAngle), c.dy + inner * math.sin(startAngle))
      ..arcTo(Rect.fromCircle(center: c, radius: outer), startAngle, endAngle - startAngle, false)
      ..arcTo(Rect.fromCircle(center: c, radius: inner), endAngle, startAngle - endAngle, false)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, border);
  }

  @override
  bool shouldRepaint(covariant SegmentPainter old) => old.isHovered != isHovered || old.isSelected != isSelected;
}

class RadialMenuItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const RadialMenuItem({required this.icon, required this.label, this.color = Colors.cyan, required this.onTap});
}
