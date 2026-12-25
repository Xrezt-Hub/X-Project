import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/client_state.dart';

class SettingsPanel extends StatelessWidget {
  const SettingsPanel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ClientState>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Performance", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          SwitchListTile(
            title: const Text("Auto Execute"),
            value: state.autoExecute,
            onChanged: (_) => state.toggleAutoExecute(),
          ),
          Slider(
            value: state.fpsLimit.toDouble(),
            min: 30,
            max: 144,
            divisions: 4,
            label: "${state.fpsLimit} FPS",
            onChanged: (val) => state.setFpsLimit(val.toInt()),
          ),
          
          const SizedBox(height: 20),
          const Text("Appearance", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          SwitchListTile(
            title: const Text("Show FPS Counter"),
            value: state.showFps,
            onChanged: (_) => state.notifyListeners(), 
          ),
          
          const SizedBox(height: 20),
          const Text("Configuration", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ListTile(
            title: const Text("Protective Config"),
            subtitle: const Text("Prevent detection by Roblox security"),
            trailing: const Icon(Icons.lock_outline),
          ),
        ],
      ),
    );
  }
}
