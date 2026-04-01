import 'package:hive_flutter/hive_flutter.dart';
import '../../features/blocking/model/blocked_app.dart';

class HiveService {
  static const String blockedAppsBoxName = 'blocked_apps';
  static const String settingsBoxName = 'settings';

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(BlockedAppAdapter());
    await Hive.openBox<BlockedApp>(blockedAppsBoxName);
    await Hive.openBox(settingsBoxName);
  }

  Box<BlockedApp> get blockedAppsBox => Hive.box<BlockedApp>(blockedAppsBoxName);
  Box get settingsBox => Hive.box(settingsBoxName);

  List<BlockedApp> getBlockedApps() {
    return blockedAppsBox.values.where((app) => app.isBlocked).toList();
  }

  List<String> getBlockedPackageNames() {
    return getBlockedApps().map((e) => e.packageName).toList();
  }

  Future<void> addOrUpdateApp(BlockedApp app) async {
    await blockedAppsBox.put(app.packageName, app);
  }

  Future<void> toggleBlock(String packageName, bool isBlocked) async {
    final app = blockedAppsBox.get(packageName);
    if (app != null) {
      app.isBlocked = isBlocked;
      await app.save();
    }
  }
}
