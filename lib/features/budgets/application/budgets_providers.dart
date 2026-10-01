import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' show DateTimeRange;

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/utils/date_period.dart';
import '../../organize/application/organize_detail_providers.dart';
import '../domain/budget_progress.dart';

/// `GET /v1/budgets?start=&end=` sends each `spent`/`pc_spent` entry's
/// `currency_id` as a raw JSON number (`11`) instead of a string — unlike
/// every other endpoint embedding this same shape (budget-limits' own
/// `spent` entries, autocomplete, ...), where it's properly quoted. The
/// generated client's `ArrayEntryWithCurrencyAndSum.currencyId` is strictly
/// typed `String?`, so it throws on this response the moment a budget has
/// any spend recorded. This bypasses the generated method (same approach as
/// [fetchAccountOverviewDatasets] for a different Firefly schema mismatch)
/// and reads only the fields this screen needs by hand. `currency_id` isn't
/// one of them, so the bug doesn't even need working around beyond that.
Future<List<Map<String, dynamic>>> _fetchBudgetsRaw(
  Dio dio,
  DateTimeRange range,
) async {
  final response = await dio.get<Map<String, dynamic>>(
    '/v1/budgets',
    queryParameters: {
      'start': range.start.toDate().toString(),
      'end': range.end.toDate().toString(),
    },
    options: Options(
      extra: {
        'secure': [
          {'type': 'http', 'scheme': 'bearer', 'name': 'local_bearer_auth'},
        ],
      },
    ),
  );
  final data = response.data?['data'];
  if (data is! List) return const [];
  return data.cast<Map<String, dynamic>>();
}

/// Every active budget's spend against its current budget-limit — the
/// Budgets tab. Fixed to month-to-date rather than a user-selectable period:
/// budget limits are themselves period-bound (Firefly's own UI defaults to
/// "this month" for the same reason), so measuring spend against a
/// differently-scoped window would misrepresent how close a budget is to
/// its cap.
final budgetsProgressProvider =
    FutureProvider.autoDispose<List<BudgetProgress>>((ref) async {
      ref.watch(ledgerRevisionProvider);
      final range = DatePeriod.monthToDate.range();
      final api = ref.watch(budgetsApiProvider);
      final dio = ref.watch(fireflyApiClientProvider).dio;
      try {
        final (rawBudgets, limitsResponse) = await (
          _fetchBudgetsRaw(dio, range),
          api.listBudgetLimit(
            start: range.start.toDate(),
            end: range.end.toDate(),
          ),
        ).wait;

        final limitByBudgetId = <String, BudgetLimitRead>{};
        for (final limit
            in limitsResponse.data?.data ?? const <BudgetLimitRead>[]) {
          final budgetId = limit.attributes.budgetId;
          if (budgetId != null) limitByBudgetId[budgetId] = limit;
        }

        final progress = <BudgetProgress>[];
        for (final raw in rawBudgets) {
          final id = raw['id'] as String;
          final attrs = (raw['attributes'] as Map).cast<String, dynamic>();
          if (attrs['active'] == false) continue;

          final spentList = attrs['spent'];
          final spentEntry = spentList is List && spentList.isNotEmpty
              ? (spentList.first as Map).cast<String, dynamic>()
              : null;
          final spent =
              double.tryParse(spentEntry?['sum']?.toString() ?? '')?.abs() ?? 0;

          final limitRead = limitByBudgetId[id];
          final limitAmount = limitRead == null
              ? null
              : double.tryParse(limitRead.attributes.amount ?? '');
          final currencyCode =
              spentEntry?['currency_code'] as String? ??
              limitRead?.attributes.currencyCode ??
              '';

          progress.add(
            BudgetProgress(
              id: id,
              name: attrs['name'] as String? ?? '',
              spent: spent,
              limit: limitAmount,
              currencyCode: currencyCode,
            ),
          );
        }

        // Budgets closest to (or over) their limit first — the ones worth
        // glancing at — then unlimited budgets by how much they've spent.
        progress.sort((a, b) {
          if (a.hasLimit != b.hasLimit) return a.hasLimit ? -1 : 1;
          if (a.hasLimit) return b.fraction.compareTo(a.fraction);
          return b.spent.compareTo(a.spent);
        });
        return progress;
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

final budgetByIdProvider = FutureProvider.autoDispose
    .family<BudgetRead, String>((ref, id) async {
      ref.watch(ledgerRevisionProvider);
      try {
        final response = await ref.watch(budgetsApiProvider).getBudget(id: id);
        final data = response.data?.data;
        if (data == null) {
          throw FireflyException('Budget not found.', statusCode: 404);
        }
        return data;
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// Shares [organizeDetailPeriodProvider] with the category/tag/uncategorized
/// detail pages — same "period-scoped spending chart + transaction list for
/// one thing" shape, so it reuses their period state and detail scaffold
/// rather than introducing a parallel one.
final budgetTransactionsProvider = FutureProvider.autoDispose
    .family<List<TransactionRead>, String>((ref, id) async {
      ref.watch(ledgerRevisionProvider);
      final range = ref.watch(organizeDetailPeriodProvider).range();
      try {
        final response = await ref
            .watch(budgetsApiProvider)
            .listTransactionByBudget(
              id: id,
              start: range.start.toDate(),
              end: range.end.toDate(),
              limit: 200,
            );
        return response.data?.data.toList() ?? [];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });
