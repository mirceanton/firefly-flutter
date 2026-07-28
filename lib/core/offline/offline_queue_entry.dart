/// A transaction-create request that couldn't reach Firefly and is waiting
/// to be retried. [payloadJson] is the exact request body — the JSON
/// built_value's `standardSerializers` would produce for a `TransactionStore`
/// — so syncing just replays the original request rather than needing a
/// second, parallel representation of "what a transaction looks like".
class OfflineQueueEntry {
  const OfflineQueueEntry({
    required this.id,
    required this.summary,
    required this.createdAt,
    required this.payloadJson,
    this.errorMessage,
  });

  final String id;
  final String summary;
  final DateTime createdAt;
  final String payloadJson;

  /// Null while pending. Set when a sync attempt fails with a real (non
  /// connectivity) error, e.g. a validation error — retrying automatically
  /// won't fix that, so the entry stops being retried until the user acts.
  final String? errorMessage;

  bool get isFailed => errorMessage != null;

  OfflineQueueEntry withError(String? message) {
    return OfflineQueueEntry(
      id: id,
      summary: summary,
      createdAt: createdAt,
      payloadJson: payloadJson,
      errorMessage: message,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'summary': summary,
    'createdAt': createdAt.toIso8601String(),
    'payloadJson': payloadJson,
    'errorMessage': errorMessage,
  };

  factory OfflineQueueEntry.fromJson(Map<String, dynamic> json) {
    return OfflineQueueEntry(
      id: json['id'] as String,
      summary: json['summary'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      payloadJson: json['payloadJson'] as String,
      errorMessage: json['errorMessage'] as String?,
    );
  }
}
