import 'package:material_ui/material_ui.dart';

import '../../../core/native/notification_capture.dart';
import '../../../core/theme/design_tokens.dart';

/// Picks which installed apps' notifications NotificationCaptureService
/// should keep. The OS-level "notification access" permission can't be
/// scoped to specific apps — this in-app filter is the only thing standing
/// between "every notification on the device" and what actually gets
/// written to disk, so selection is saved immediately per toggle rather
/// than requiring an explicit save step.
class NotificationCaptureAppPickerScreen extends StatefulWidget {
  const NotificationCaptureAppPickerScreen({super.key});

  @override
  State<NotificationCaptureAppPickerScreen> createState() =>
      _NotificationCaptureAppPickerScreenState();
}

class _NotificationCaptureAppPickerScreenState
    extends State<NotificationCaptureAppPickerScreen> {
  late final Future<List<InstalledApp>> _appsFuture;
  Set<String>? _selected;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _appsFuture = listInstalledApps();
    getTrackedPackages().then((tracked) {
      if (mounted) setState(() => _selected = tracked);
    });
  }

  void _toggle(String packageName, bool checked) {
    final selected = _selected;
    if (selected == null) return;
    setState(() {
      if (checked) {
        selected.add(packageName);
      } else {
        selected.remove(packageName);
      }
    });
    setTrackedPackages(selected);
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    return Scaffold(
      appBar: AppBar(title: const Text('Apps to capture')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search apps',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<InstalledApp>>(
                future: _appsFuture,
                builder: (context, snapshot) {
                  if (!snapshot.hasData || selected == null) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final apps = snapshot.data!
                      .where(
                        (app) => app.label.toLowerCase().contains(
                          _query.toLowerCase(),
                        ),
                      )
                      .toList();
                  if (apps.isEmpty) {
                    return const Center(child: Text('No apps match.'));
                  }
                  return ListView.builder(
                    itemCount: apps.length,
                    itemBuilder: (context, index) {
                      final app = apps[index];
                      return CheckboxListTile(
                        title: Text(app.label),
                        subtitle: Text(
                          app.packageName,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        value: selected.contains(app.packageName),
                        onChanged: (checked) =>
                            _toggle(app.packageName, checked ?? false),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
