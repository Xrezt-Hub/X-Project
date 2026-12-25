import 'package:flutter/material.dart';

class ScriptHub extends StatelessWidget {
  const ScriptHub({Key? key}) : super(key: key);

  final List<Map<String, String>> _scripts = [
    {"title": "Blox Fruits Auto Farm", "author": "DeltaDev", "category": "RPG"},
    {"title": "Speed Hack V2", "author": "ProGamer", "category": "Utility"},
    {"title": "ESP Wallhack", "author": "SniperX", "category": "FPS"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search Scripts...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _scripts.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    title: Text(_scripts[index]["title"]!),
                    subtitle: Text("By ${_scripts[index]["author"]} • ${_scripts[index]["category"]}"),
                    trailing: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Loaded ${_scripts[index]['title']}")),
                        );
                      },
                      child: const Text("Load"),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
