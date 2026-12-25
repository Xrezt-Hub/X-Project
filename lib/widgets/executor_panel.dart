import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/client_state.dart';
import '../widgets/script_editor.dart';
import '../widgets/console_view.dart';

class ExecutorPanel extends StatelessWidget {
  const ExecutorPanel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final state = context.read<ClientState>();
    final height = MediaQuery.of(context).size.height * 0.8;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E), 
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: state.themeColor, width: 1),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF252538),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Luau Executor", style: TextStyle(color: state.themeColor, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
          ),
          
          Expanded(
            child: TabBarView(
              children: [
                Column(
                  children: [
                    Expanded(child: const ScriptEditor()),
                    Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: state.themeColor),
                            onPressed: () => state.addConsoleLog("Executing..."),
                            child: const Text("Execute"),
                          ),
                          const SizedBox(width: 10),
                          OutlinedButton(
                            onPressed: () {},
                            child: const Text("Clear"),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                
                const ConsoleView(),
                
                const Center(child: Text("Script Hub Loading...", style: TextStyle(color: Colors.grey))),
              ],
              controller: TabController(length: 3, vsync: TickerProviderStateMixin??.newTicker()), 
            ),
          ),
        ],
      ),
    );
  }
}
