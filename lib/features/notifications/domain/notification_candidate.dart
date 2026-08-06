import '../../../core/storage/notification_review_storage.dart';

/// One or more correlated [ParsedNotificationEvent]s merged into a single
/// candidate transaction, ready to show in the review queue.
class NotificationCandidate {
  const NotificationCandidate({
    required this.id,
    required this.timestamp,
    required this.amount,
    required this.merchant,
    required this.account,
    required this.rawSourceLabel,
  });

  /// Derived purely from content (source + timestamp + amount), so it's
  /// stable across re-parses of the same raw capture file — that stability
  /// is what lets `NotificationReviewStorage` remember which candidates the
  /// user already resolved.
  final String id;

  /// The earliest event in the cluster — closest to the actual purchase
  /// moment when a bank + Wallet notification pair got merged.
  final DateTime timestamp;

  final double amount;
  final String? merchant;

  /// Null when no event in the cluster resolved to a known source (an
  /// unrecognized Google Wallet payment-method label).
  final NotificationSourceAccount? account;

  /// The raw Wallet label, kept for display when [account] is null.
  final String? rawSourceLabel;
}
