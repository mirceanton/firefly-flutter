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
    this.textLines = const [],
  });

  final DateTime timestamp;
  final String package;
  final String? title;
  final String? text;
  final String? bigText;

  /// InboxStyle notifications (several messages bundled into one) carry
  /// their real content here, with [text] reduced to a summary like
  /// "2 new transactions".
  final List<String> textLines;

  /// `text` and `bigText` are identical whenever both are present — this is
  /// whichever one exists.
  String? get body => bodies.firstOrNull;

  /// Every non-empty text field worth matching a parser against, fullest
  /// first: `bigText` can hold the untruncated message when `text` is
  /// cut short, and `textLines` covers bundled notifications.
  List<String> get bodies {
    final seen = <String>{};
    return [
      for (final candidate in [bigText, text, ...textLines])
        if (candidate != null && candidate.trim().isNotEmpty)
          if (seen.add(candidate.trim())) candidate.trim(),
    ];
  }

  bool get isEmpty => (title == null || title!.trim().isEmpty) && body == null;

  factory CaptureRecord.fromJson(Map<String, dynamic> json) {
    return CaptureRecord(
      timestamp: DateTime.parse(json['timestamp'] as String),
      package: json['package'] as String,
      title: json['title'] as String?,
      text: json['text'] as String?,
      bigText: json['bigText'] as String?,
      textLines: [
        for (final line in (json['textLines'] as List<dynamic>? ?? const []))
          if (line is String) line,
      ],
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
