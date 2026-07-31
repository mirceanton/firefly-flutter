import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Dev-only capture tool: pairs with the native `NotificationCaptureService`
/// (android/app/.../NotificationCaptureService.kt), which logs notifications
/// from an allowlist of banking apps to a JSONL file as real samples for
/// building the future notification-to-transaction parser.
///
/// `getApplicationSupportDirectory()` resolves to the exact same path the
/// native side writes to (Android's `context.filesDir`, unmodified — see
/// path_provider_android's `getApplicationSupportPath()`), so both sides
/// agree on the file's location without needing a channel call to look it up.
const _notificationCaptureChannel = MethodChannel(
  'com.mirceanton.firefly_flutter/notification_capture',
);

const _captureFileName = 'notification_capture.jsonl';

/// Opens Android's notification listener access settings screen — there's
/// no runtime permission dialog for this, it's the only way to grant it
/// short of an adb command.
Future<void> openNotificationAccessSettings() async {
  await _notificationCaptureChannel.invokeMethod(
    'openNotificationAccessSettings',
  );
}

Future<File> notificationCaptureFile() async {
  final dir = await getApplicationSupportDirectory();
  return File('${dir.path}/$_captureFileName');
}

/// Number of captured notification samples currently on disk.
Future<int> countCapturedNotifications() async {
  final file = await notificationCaptureFile();
  if (!file.existsSync()) return 0;
  final lines = await file.readAsLines();
  return lines.where((line) => line.trim().isNotEmpty).length;
}

class InstalledApp {
  const InstalledApp({required this.packageName, required this.label});

  final String packageName;
  final String label;
}

/// Every launchable app on the device — the source list for the capture
/// app picker. Excludes background-only/system packages, since those can't
/// meaningfully be attributed to "an app you'd recognize and want to track".
Future<List<InstalledApp>> listInstalledApps() async {
  final result = await _notificationCaptureChannel.invokeMethod<List<Object?>>(
    'listInstalledApps',
  );
  return (result ?? const [])
      .cast<Map<Object?, Object?>>()
      .map(
        (m) => InstalledApp(
          packageName: m['packageName']! as String,
          label: m['label']! as String,
        ),
      )
      .toList();
}

/// The packages NotificationCaptureService currently writes samples for.
/// Source of truth is native SharedPreferences, not this app's own storage —
/// the service reads it directly and may run without the Flutter engine
/// active at all.
Future<Set<String>> getTrackedPackages() async {
  final result = await _notificationCaptureChannel.invokeMethod<List<Object?>>(
    'getTrackedPackages',
  );
  return (result ?? const []).cast<String>().toSet();
}

Future<void> setTrackedPackages(Set<String> packages) async {
  await _notificationCaptureChannel.invokeMethod(
    'setTrackedPackages',
    packages.toList(),
  );
}
