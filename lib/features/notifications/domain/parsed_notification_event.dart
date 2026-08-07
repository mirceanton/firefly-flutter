import '../../../core/storage/notification_review_storage.dart';

/// A single captured notification, parsed into what it says about a
/// purchase. One real-world purchase can produce more than one of these
/// (e.g. a bank app's own notification plus Google Wallet's tap-to-pay
/// notification for the same charge) — `notification_correlator.dart`
/// merges those into one [NotificationCandidate].
class ParsedNotificationEvent {
  const ParsedNotificationEvent({
    required this.timestamp,
    required this.amount,
    this.merchant,
    this.balance,
    this.account,
    this.rawSourceLabel,
    this.isPrimaryMerchantSource = false,
  });

  final DateTime timestamp;
  final double amount;
  final String? merchant;

  /// Running account balance after this transaction, when the source
  /// notification includes one (Revolut only).
  final double? balance;

  /// The resolved payment source, or null when a Google Wallet notification's
  /// trailing label doesn't match any known source — still surfaced rather
  /// than dropped, since it's still a real charge.
  final NotificationSourceAccount? account;

  /// The raw Wallet payment-method label ("with Revolut", "ERRO - Ticket
  /// Restaurant...") — kept for display when [account] couldn't be resolved.
  final String? rawSourceLabel;

  /// True for sources whose merchant name is already cleaned up (Revolut)
  /// rather than raw POS text (Google Wallet) — the correlator prefers this
  /// merchant name when merging a cluster.
  final bool isPrimaryMerchantSource;
}
