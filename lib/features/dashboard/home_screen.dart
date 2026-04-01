import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';
import '../blocking/app_selection_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nativeService = ref.read(nativeServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Focus Blocker')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.apps),
              label: const Text('Manage Blocked Apps'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AppSelectionScreen()),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.settings_accessibility),
              label: const Text('Check Permissions'),
              onPressed: () async {
                final isEnabled = await nativeService.isAccessibilityServiceEnabled();
                if (!context.mounted) return;
                
                if (!isEnabled) {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Permission Required'),
                      content: const Text('Please enable the Accessibility Service to allow app blocking.'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            nativeService.openAccessibilitySettings();
                            Navigator.pop(context);
                          },
                          child: const Text('Open Settings'),
                        ),
                      ],
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Service is Active!')),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
