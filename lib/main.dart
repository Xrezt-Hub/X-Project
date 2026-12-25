import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/client_state.dart';
import 'widgets/floating_overlay.dart';
import 'native/roblox_engine.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await RobloxEngine.injectLibrary();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ClientState()),
      ],
      child: const DeltaRobloxClient(),
    ),
  );
}

class DeltaRobloxClient extends StatelessWidget {
  const DeltaRobloxClient({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'X Project',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: const Color(0xFF6C63FF),
        scaffoldBackgroundColor: const Color(0xFF12121A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E2E),
          elevation: 0,
        ),
        cardTheme: CardTheme(
          color: const Color(0xFF252538),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            color: Colors.black,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.gamepad, size: 100, color: Colors.grey),
                  const Text("Roblox Game Running", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          
          Consumer<ClientState>(
            builder: (context, state, child) {
              if (state.showFps) {
                return Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text("60 FPS", style: TextStyle(color: Colors.green, fontSize: 12)),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),

          const FloatingOverlay(),
        ],
      ),
    );
  }
}
