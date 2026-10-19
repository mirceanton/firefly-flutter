import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Pairs with the native `NotificationCaptureService`
/// (android/app/.../NotificationCaptureService.kt), which logs notifications
/// from a user-picked set of banking apps to a JSONL file that
/// `notification_parsers.dart` turns into candidate transactions.
///
/// `getApplicationSupportDirectory()` resolves to the exact same path the
/// native side writes to (Android's `context.filesDir`, unmodified — see
/// path_provider_android's `getApplicationSupportPath()`), so both sides
/// agree on the file's location without needing a channel call to look it up.
const _notificationCaptureChannel = MethodChannel(
  'com.mirceanton.firefly_flutter/notification_capture',
);

const _captureFileName = 'notification_capture.jsonl';

/// Notification capture only exists on Android — there's no equivalent
/// listener API anywhere else this app builds for.
bool get notificationCaptureSupported =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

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

class NotificationCaptureStatus {
  const NotificationCaptureStatus({
    required this.listenerAccessGranted,
    required this.alertsEnabled,
  });

  /// Whether "notification access" is granted — without it nothing gets
  /// captured at all.
  final bool listenerAccessGranted;

  /// Whether this app may post its own notifications (Android 13+ runtime
  /// permission) — without it captures still land in the review queue,
  /// just silently.
  final bool alertsEnabled;
}

Future<NotificationCaptureStatus> getNotificationCaptureStatus() async {
  final result = await _notificationCaptureChannel
      .invokeMapMethod<String, Object?>('getCaptureStatus');
  return NotificationCaptureStatus(
    listenerAccessGranted: result?['listenerAccessGranted'] == true,
    alertsEnabled: result?['alertsEnabled'] == true,
  );
}

/// Shows Android 13+'s notification permission dialog, if Android still
/// allows asking. The result isn't reported back — re-check
/// [getNotificationCaptureStatus] once the app resumes.
Future<void> requestCaptureAlertPermission() async {
  await _notificationCaptureChannel.invokeMethod('requestAlertPermission');
}

Future<void> openAppNotificationSettings() async {
  await _notificationCaptureChannel.invokeMethod('openAppNotificationSettings');
}

/// Removes the "captured transaction" notification for [candidateId], once
/// it's been handled in-app.
Future<void> cancelCaptureNotification(String candidateId) async {
  if (!notificationCaptureSupported) return;
  await _notificationCaptureChannel.invokeMethod(
    'cancelCaptureNotification',
    candidateId,
  );
}

/// A capture notification (or its "Edit" button) that opened the app.
class CaptureOpenRequest {
  const CaptureOpenRequest({required this.candidateId, required this.edit});

  final String candidateId;

  /// True for the "Edit" button — go straight to the transaction form
  /// rather than just the review pager.
  final bool edit;
}

/// Consumes the pending open request, if a capture notification launched
/// or resumed the app since the last call.
Future<CaptureOpenRequest?> takePendingCaptureOpen() async {
  if (!notificationCaptureSupported) return null;
  final result = await _notificationCaptureChannel
      .invokeMapMethod<String, Object?>('takePendingCaptureOpen');
  final id = result?['id'];
  if (id is! String) return null;
  return CaptureOpenRequest(candidateId: id, edit: result?['edit'] == true);
}

/// Native → Dart events on the capture channel: [onCapturesChanged] after
/// a new capture was processed or a notification's "Save" button submitted
/// one in the background (`saved`), and [onOpenRequested] when a capture
/// notification was tapped while the app was already running (follow up
/// with [takePendingCaptureOpen]).
void listenForCaptureEvents({
  required void Function({required bool saved}) onCapturesChanged,
  required VoidCallback onOpenRequested,
}) {
  if (!notificationCaptureSupported) return;
  _notificationCaptureChannel.setMethodCallHandler((call) async {
    switch (call.method) {
      case 'capturesChanged':
        final args = call.arguments;
        onCapturesChanged(saved: args is Map && args['saved'] == true);
      case 'captureOpenRequested':
        onOpenRequested();
    }
  });
}
