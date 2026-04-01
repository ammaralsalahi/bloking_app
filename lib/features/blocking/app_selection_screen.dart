import 'package:device_apps/device_apps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import 'model/blocked_app.dart';

final installedAppsProvider = FutureProvider<List<ApplicationWithIcon>>((ref) async {
  final apps = await DeviceApps.getInstalledApplications(
    includeAppIcons: true,
    includeSystemApps: true,
    onlyAppsWithLaunchIntent: true,
  );
  return apps.cast<ApplicationWithIcon>();
});

class AppSelectionScreen extends ConsumerWidget {
  const AppSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appsAsync = ref.watch(installedAppsProvider);
    final hiveService = ref.read(hiveServiceProvider);
    final nativeService = ref.read(nativeServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Select Apps to Block')),
      body: appsAsync.when(
        data: (apps) {
          return ListView.builder(
            itemCount: apps.length,
            itemBuilder: (context, index) {
              final app = apps[index];
              final isBlocked = hiveService.blockedAppsBox.containsKey(app.packageName) &&
                  hiveService.blockedAppsBox.get(app.packageName)!.isBlocked;

              return ListTile(
                leading: Image.memory(app.icon, width: 40, height: 40),
                title: Text(app.appName),
                subtitle: Text(app.packageName),
                trailing: Switch(
                  value: isBlocked,
                  onChanged: (value) async {
                    if (value) {
                      await hiveService.addOrUpdateApp(BlockedApp(
                        packageName: app.packageName,
                        appName: app.appName,
                        isBlocked: true,
                      ));
                    } else {
                      await hiveService.toggleBlock(app.packageName, false);
                    }
                    
                    // Sync with Native
                    final blockedPackages = hiveService.getBlockedPackageNames();
                    await nativeService.setBlockedApps(blockedPackages);
                    
                    // Force rebuild (simple way for now)
                    ref.invalidate(installedAppsProvider);
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
