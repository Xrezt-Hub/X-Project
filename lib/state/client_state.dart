import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ClientState extends ChangeNotifier {
  // --- Settings ---
  bool _autoExecute = false;
  int _fpsLimit = 60;
  Color _themeColor = const Color(0xFF6C63FF); // Delta Purple
  bool _showFps = true;
  
  // --- Execution ---
  List<String> _scripts = [];
  String _activeScriptContent = '';
  List<String> _consoleLogs = [];
  Map<String, String> _scriptTabs = {}; // ID -> Name
  
  // --- UI State ---
  bool _isOverlayVisible = true;
  Offset _overlayPosition = const Offset(300, 500); 
  Size _overlaySize = const Size(300, 500);

  // Getters
  bool get autoExecute => _autoExecute;
  int get fpsLimit => _fpsLimit;
  Color get themeColor => _themeColor;
  bool get showFps => _showFps;
  List<String> get scripts => _scripts;
  String get activeScriptContent => _activeScriptContent;
  List<String> get consoleLogs => _consoleLogs;
  bool get isOverlayVisible => _isOverlayVisible;
  Offset get overlayPosition => _overlayPosition;
  Size get overlaySize => _overlaySize;

  // Actions
  void toggleAutoExecute() {
    _autoExecute = !_autoExecute;
    notifyListeners();
  }

  void setFpsLimit(int limit) {
    _fpsLimit = limit;
    notifyListeners();
  }

  void addConsoleLog(String log) {
    _consoleLogs.add(log);
    if (_consoleLogs.length > 100) _consoleLogs.removeAt(0);
    notifyListeners();
  }

  void setActiveScript(String content) {
    _activeScriptContent = content;
    notifyListeners();
  }

  void toggleOverlayVisibility() {
    _isOverlayVisible = !_isOverlayVisible;
    notifyListeners();
  }

  void updateOverlayPosition(Offset newPos) {
    _overlayPosition = newPos;
    notifyListeners();
  }

  // Save/Load simulated
  Future<void> saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('auto_execute', _autoExecute);
    prefs.setInt('fps_limit', _fpsLimit);
    prefs.setString('theme_color', _themeColor.value.toRadixString(16));
    prefs.setBool('show_fps', _showFps);
  }
}
