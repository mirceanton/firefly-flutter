import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/auth/auth_state.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/offline/offline_queue_storage.dart';
import '../../../core/storage/notification_review_storage.dart';
import '../../../core/utils/money.dart';
import '../domain/notification_candidate.dart';
import 'notification_review_providers.dart';

const _channel = MethodChannel(
  'com.mirceanton.firefly_flutter/capture_background',
);

/// Only candidates this recent get a notification — the first run after
/// enabling alerts shouldn't fire one for every old capture in the log.
const _alertWindow = Duration(hours: 24);

/// Body of `captureBackgroundMain` (lib/main.dart): the Dart side of the
/// native, UI-less `CaptureEngine`. Reuses the app's own providers through
/// a fresh [ProviderContainer] per call, so parsing, account mapping and
/// submission behave exactly like they do in the review pager.
Future<void> runCaptureBackground() async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  _channel.setMethodCallHandler((call) async {
    switch (call.method) {
      case 'process':
        return _process();
      case 'quickSave':
        return _quickSave(call.arguments as String);
    }
    throw MissingPluginException('No handler for ${call.method}');
  });
  await _channel.invokeMethod('ready');
}

/// Returns one alert map per recent pending candidate, for
/// `CaptureNotifications.show`: `id`, `title`, `text`, `whenMillis`,
/// `canSave` (has a mapped account), `isNew` (never alerted before).
Future<List<Map<String, Object?>>> _process() async {
  final container = ProviderContainer();
  try {
    final candidates = await container.read(
      notificationCandidatesProvider.future,
    );
    final mapping = await container.read(
      notificationSourceMappingProvider.future,
    );
    final storage = NotificationReviewStorage(
      await container.read(sharedPreferencesProvider.future),
    );
    final alerted = storage.alertedIds();
    final cutoff = DateTime.now().subtract(_alertWindow);

    final alerts = <Map<String, Object?>>[];
    for (final candidate in candidates) {
      if (candidate.timestamp.isBefore(cutoff)) continue;
      alerts.add(
        _alertFor(
          candidate,
          canSave: mapping[candidate.account] != null,
          isNew: !alerted.contains(candidate.id),
        ),
      );
    }
    // Only ids still pending are worth remembering — a resolved candidate
    // can't come back.
    await storage.saveAlertedIds({
      for (final candidate in candidates)
        if (alerted.contains(candidate.id) ||
            alerts.any((a) => a['id'] == candidate.id))
          candidate.id,
    });
    return alerts;
  } finally {
    container.dispose();
  }
}

Map<String, Object?> _alertFor(
  NotificationCandidate candidate, {
  required bool canSave,
  required bool isNew,
}) {
  final amount = Money(candidate.amount, 'RON').format();
  final merchant = candidate.merchant ?? 'Unknown merchant';
  final source =
      candidate.account?.label ?? candidate.rawSourceLabel ?? 'Unknown source';
  final time = DateFormat.Hm().format(candidate.timestamp.toLocal());
  return {
    'id': candidate.id,
    'title': '$amount · $merchant',
    'text': canSave
        ? '$source · $time'
        : '$source · $time — pick a Firefly account for it to save.',
    'whenMillis': candidate.timestamp.millisecondsSinceEpoch,
    'canSave': canSave,
    'isNew': isNew,
  };
}

/// Submits a candidate as-is. Returns `{status: saved|queued|gone|failed,
/// message?}` — `gone` when it was already resolved elsewhere (e.g. saved
/// from the app in the meantime).
Future<Map<String, Object?>> _quickSave(String candidateId) async {
  final container = ProviderContainer();
  try {
    final auth = await container.read(authNotifierProvider.future);
    if (auth is! Authenticated) {
      return _failed('not connected to Firefly');
    }
    final candidates = await container.read(
      notificationCandidatesProvider.future,
    );
    final candidate = candidates.where((c) => c.id == candidateId).firstOrNull;
    if (candidate == null) return {'status': 'gone'};

    final mapping = await container.read(
      notificationSourceMappingProvider.future,
    );
    final accountId = mapping[candidate.account];
    if (accountId == null) {
      return _failed('no Firefly account picked for this source');
    }

    final outcome = await container
        .read(notificationCandidatesProvider.notifier)
        .quickSave(candidate, accountId);
    return {'status': outcome.name};
  } on FireflyException catch (e) {
    return _failed(e.message);
  } catch (e) {
    return _failed(e.toString());
  } finally {
    container.dispose();
  }
}

Map<String, Object?> _failed(String message) => {
  'status': 'failed',
  'message': message,
};
