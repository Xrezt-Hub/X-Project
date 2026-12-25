import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/client_state.dart';
import '../widgets/executor_panel.dart';

class FloatingOverlay extends StatefulWidget {
  const FloatingOverlay({Key? key}) : super(key: key);

  @override
  State<FloatingOverlay> createState() => _FloatingOverlayState();
}

class _FloatingOverlayState extends State<FloatingOverlay> {
  late Offset _position;
  final double _iconSize = 50.0;

  @override
  void initState() {
    super.initState();
    _position = const Offset(300, 500); 
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ClientState>();
    
    if (!state.isOverlayVisible) return const SizedBox.shrink();

    return Positioned(
      left: _position.dx,
      top: _position.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _position += details.delta;
          });
          state.updateOverlayPosition(_position);
        },
        onTap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const ExecutorPanel(),
          );
        },
        child: Container(
          width: _iconSize,
          height: _iconSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: state.themeColor.withOpacity(0.9),
            boxShadow: [
              BoxShadow(
                color: state.themeColor.withOpacity(0.5),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Icon(Icons.bug_report, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}
