import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:material_ui/material_ui.dart' show DateTimeRange;

/// Raw hand-parsed call to `/v1/chart/account/overview`. Firefly's OpenAPI
/// spec models each chart entry only as `{"key": string}` — it can't
/// statically express "one arbitrary date key mapped to a numeric value" —
/// so the generated client silently drops the value half of every point.
/// This bypasses the generated method and parses the real
/// `"entries": {"2026-01-01T...": "123.45", ...}` shape by hand.
///
/// Also bypasses the request metadata `BearerAuthInterceptor` keys off of
/// (the real endpoint methods embed `options.extra['secure']`), so it's
/// added back manually — without it requests go out unauthenticated and
/// Firefly redirects to `/login`, which browsers then block as a CORS
/// violation on web.
///
/// Returns each dataset as-is (keyed by `label` — the account name — and
/// `entries` — a date-string-to-balance-string map); callers pick out and
/// parse whichever accounts they care about via [parseAccountOverviewEntries].
Future<List<Map<String, dynamic>>> fetchAccountOverviewDatasets(
  Dio dio,
  DateTimeRange range,
) async {
  final response = await dio.get<List<dynamic>>(
    '/v1/chart/account/overview',
    queryParameters: {
      'start': range.start.toDate().toString(),
      'end': range.end.toDate().toString(),
      'preselected': 'assets',
      // Without this Firefly picks a bucket size itself (often ~1M for
      // anything over a few weeks), which can collapse a short selected
      // range down to 0-1 points. Forcing daily buckets keeps trends
      // meaningful across every period option, short or long.
      'period': '1D',
    },
    options: Options(
      extra: {
        'secure': [
          {'type': 'http', 'scheme': 'bearer', 'name': 'local_bearer_auth'},
        ],
      },
    ),
  );
  return (response.data ?? const []).cast<Map<String, dynamic>>();
}

/// Same endpoint and same wire-format caveats as [fetchAccountOverviewDatasets]
/// (see its doc comment), but scoped to exactly one account via `accounts[]`
/// instead of `preselected`. `preselected=assets` (and `preselected=all`)
/// only ever return asset accounts — confirmed live against a real Firefly
/// instance, where `preselected=expense` also doesn't return the account
/// callers need by name. `accounts[]=<id>` correctly scopes the response to
/// one specific account regardless of its type (asset, expense, revenue,
/// ...), so this is the right shape for "one account's balance history"
/// callers like the account detail chart, as opposed to the
/// all-assets-in-one-call callers that want every asset account at once.
///
/// Returns the single dataset for [accountId], or `null` if Firefly returned
/// nothing for it.
Future<Map<String, dynamic>?> fetchAccountOverviewDataset(
  Dio dio,
  DateTimeRange range,
  String accountId,
) async {
  final response = await dio.get<List<dynamic>>(
    '/v1/chart/account/overview',
    queryParameters: {
      'start': range.start.toDate().toString(),
      'end': range.end.toDate().toString(),
      'accounts[]': [accountId],
      // See fetchAccountOverviewDatasets: forces daily buckets so short
      // selected ranges don't collapse down to 0-1 points.
      'period': '1D',
    },
    options: Options(
      extra: {
        'secure': [
          {'type': 'http', 'scheme': 'bearer', 'name': 'local_bearer_auth'},
        ],
      },
    ),
  );
  final datasets = (response.data ?? const []).cast<Map<String, dynamic>>();
  return datasets.isEmpty ? null : datasets.first;
}

/// Parses one dataset's `entries` map into chronologically sorted
/// (date, balance) points.
List<MapEntry<DateTime, double>> parseAccountOverviewEntries(
  Map<String, dynamic> dataset,
) {
  final entries = dataset['entries'];
  if (entries is! Map) return const [];
  final points = [
    for (final entry in entries.entries)
      MapEntry(
        DateTime.parse(entry.key as String),
        double.tryParse(entry.value.toString()) ?? 0,
      ),
  ]..sort((a, b) => a.key.compareTo(b.key));
  return points;
}
