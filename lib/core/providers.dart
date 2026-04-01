import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database/hive_service.dart';
import 'services/native_service.dart';

final hiveServiceProvider = Provider<HiveService>((ref) => HiveService());
final nativeServiceProvider = Provider<NativeService>((ref) => NativeService());
