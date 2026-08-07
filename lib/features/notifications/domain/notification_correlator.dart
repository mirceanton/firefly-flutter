import '../../../core/storage/notification_review_storage.dart';
import 'notification_candidate.dart';
import 'parsed_notification_event.dart';

/// How close together (by timestamp) two events for the same source +
/// amount need to be to count as the same purchase. Observed real gap
/// between a bank notification and its Google Wallet counterpart was ≤10s;
/// this doubles that margin without being wide enough to merge unrelated
/// same-amount purchases hours apart (e.g. repeated transit fares).
const _correlationWindow = Duration(seconds: 20);

/// Merges parsed notification events into candidate transactions. A single
/// purchase often produces two events (a bank app's own notification plus
/// Google Wallet's tap-to-pay notification for the same charge, ~1-10s
/// apart) — those get merged into one [NotificationCandidate] here rather
/// than double-counted.
List<NotificationCandidate> correlate(List<ParsedNotificationEvent> events) {
  final groups = <String, List<ParsedNotificationEvent>>{};
  for (final event in events) {
    groups.putIfAbsent(_groupKey(event), () => []).add(event);
  }

  final candidates = <NotificationCandidate>[];
  for (final group in groups.values) {
    group.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    var clusterStart = 0;
    for (var i = 1; i <= group.length; i++) {
      final gapExceeded =
          i == group.length ||
          group[i].timestamp.difference(group[i - 1].timestamp) >
              _correlationWindow;
      if (gapExceeded) {
        candidates.add(_merge(group.sublist(clusterStart, i)));
        clusterStart = i;
      }
    }
  }

  candidates.sort((a, b) => a.timestamp.compareTo(b.timestamp));
  return candidates;
}

String _groupKey(ParsedNotificationEvent event) {
  final source = event.account?.name ?? 'unknown:${event.rawSourceLabel}';
  final amountCents = (event.amount * 100).round();
  return '${source}_$amountCents';
}

NotificationCandidate _merge(List<ParsedNotificationEvent> cluster) {
  final earliest = cluster.first;

  String? merchant;
  for (final event in cluster) {
    if (event.merchant == null) continue;
    if (event.isPrimaryMerchantSource) {
      merchant = event.merchant;
      break;
    }
    merchant ??= event.merchant;
  }

  NotificationSourceAccount? account;
  String? rawSourceLabel;
  for (final event in cluster) {
    account ??= event.account;
    rawSourceLabel ??= event.rawSourceLabel;
  }

  final source = account?.name ?? 'unknown:$rawSourceLabel';
  final id =
      '${source}_${earliest.timestamp.toIso8601String()}_'
      '${earliest.amount.toStringAsFixed(2)}';

  return NotificationCandidate(
    id: id,
    timestamp: earliest.timestamp,
    amount: earliest.amount,
    merchant: merchant,
    account: account,
    rawSourceLabel: rawSourceLabel,
  );
}
