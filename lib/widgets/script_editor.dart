import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/client_state.dart';

class ScriptEditor extends StatefulWidget {
  const ScriptEditor({Key? key}) : super(key: key);

  @override
  State<ScriptEditor> createState() => _ScriptEditorState();
}

class _ScriptEditorState extends State<ScriptEditor> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller.text = '-- Delta Lua Script\nprint("Hello from Delta")';
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ClientState>();
    
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        maxLines: null,
        expands: true,
        style: const TextStyle(fontFamily: 'Courier New', fontSize: 14),
        decoration: InputDecoration(
          hintText: "Enter Luau code here...",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          fillColor: const Color(0xFF12121A),
          filled: true,
          suffixIcon: PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'copy') {
                state.addConsoleLog("Copied to clipboard");
              } else if (value == 'save') {
                state.addConsoleLog("Script saved locally");
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(value: 'copy', child: Text('Copy')),
              const PopupMenuItem<String>(value: 'save', child: Text('Save')),
            ],
            icon: const Icon(Icons.more_vert, color: Colors.grey),
          ),
        ),
        onChanged: (text) {
          state.setActiveScript(text);
        },
      ),
    );
  }
}
