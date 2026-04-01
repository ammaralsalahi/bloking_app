import 'package:hive/hive.dart';

part 'blocked_app.g.dart';

@HiveType(typeId: 0)
class BlockedApp extends HiveObject {
  @HiveField(0)
  final String packageName;

  @HiveField(1)
  final String appName;

  @HiveField(2)
  int dailyLimitSeconds;

  @HiveField(3)
  int usageSeconds;

  @HiveField(4)
  bool isBlocked;

  BlockedApp({
    required this.packageName,
    required this.appName,
    this.dailyLimitSeconds = 1800, // 30 mins default
    this.usageSeconds = 0,
    this.isBlocked = false,
  });
}
