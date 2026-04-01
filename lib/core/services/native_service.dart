import 'package:flutter/services.dart';

class NativeService {
  static const _channel = MethodChannel('com.antigravity.blockingapp/native');

  Future<void> setBlockedApps(List<String> packageNames) async {
    try {
      await _channel.invokeMethod('setBlockedApps', packageNames);
    } on PlatformException catch (e) {
      print("Failed to set blocked apps: '${e.message}'.");
    }
  }

  Future<bool> isAccessibilityServiceEnabled() async {
    try {
      final bool result = await _channel.invokeMethod('isAccessibilityServiceEnabled');
      return result;
    } on PlatformException catch (e) {
      print("Failed to check accessibility service: '${e.message}'.");
      return false;
    }
  }

  Future<void> openAccessibilitySettings() async {
    try {
      await _channel.invokeMethod('openAccessibilitySettings');
    } on PlatformException catch (e) {
      print("Failed to open settings: '${e.message}'.");
    }
  }
}
