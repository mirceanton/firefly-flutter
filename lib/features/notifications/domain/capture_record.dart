import 'dart:convert';

/// One line of the raw JSONL notification capture written by
/// `NotificationCaptureService` (android/app/.../NotificationCaptureService.kt).
class CaptureRecord {
  const CaptureRecord({
    required this.timestamp,
    required this.package,
    this.title,
    this.text,
    this.bigText,
  });

  final DateTime timestamp;
  final String package;
  final String? title;
  final String? text;
  final String? bigText;

  /// `text` and `bigText` are identical whenever both are present — this is
  /// whichever one exists, the field the per-app parsers match against.
  String? get body {
    final t = text?.trim();
    if (t != null && t.isNotEmpty) return t;
    final big = bigText?.trim();
    return (big != null && big.isNotEmpty) ? big : null;
  }

  bool get isEmpty => (title == null || title!.trim().isEmpty) && body == null;

  factory CaptureRecord.fromJson(Map<String, dynamic> json) {
    return CaptureRecord(
      timestamp: DateTime.parse(json['timestamp'] as String),
      package: json['package'] as String,
      title: json['title'] as String?,
      text: json['text'] as String?,
      bigText: json['bigText'] as String?,
    );
  }
}

/// Parses the notification capture JSONL file into records, skipping blank
/// lines and any line that fails to decode — a partial trailing write is a
/// real possibility since the native side appends with a plain file write
/// while this could be read mid-append.
///
/// Also drops exact-repeat lines: Android and/or the source apps sometimes
/// repost the identical notification (same title/text/timestamp) seconds
/// apart, which would otherwise double-count as two purchases.
List<CaptureRecord> parseCaptureFile(String contents) {
  final records = <CaptureRecord>[];
  final seenLines = <String>{};
  for (final rawLine in const LineSplitter().convert(contents)) {
    final line = rawLine.trim();
    if (line.isEmpty || !seenLines.add(line)) continue;
    try {
      final json = jsonDecode(line) as Map<String, dynamic>;
      final record = CaptureRecord.fromJson(json);
      if (!record.isEmpty) records.add(record);
    } catch (_) {
      continue;
    }
  }
  return records;
}
