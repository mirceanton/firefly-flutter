import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';

/// All active asset accounts, sorted the way Firefly returns them (its own
/// user-configured order).
final assetAccountsProvider = FutureProvider.autoDispose<List<AccountRead>>((
  ref,
) async {
  final api = ref.watch(accountsApiProvider);
  try {
    final response = await api.listAccount(type: AccountTypeFilter.asset);
    final accounts = response.data?.data.toList() ?? [];
    accounts.sort((a, b) {
      final orderA = a.attributes.order ?? 0;
      final orderB = b.attributes.order ?? 0;
      return orderA.compareTo(orderB);
    });
    return accounts;
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});

/// Net worth grouped by currency, since Firefly accounts may not all share
/// one currency and this app doesn't do cross-currency conversion (out of
/// scope for v1 per PLAN.md).
class CurrencyTotal {
  const CurrencyTotal(this.currencyCode, this.total);

  final String currencyCode;
  final double total;
}

final netWorthByCurrencyProvider = Provider.autoDispose<List<CurrencyTotal>>((
  ref,
) {
  final accounts = ref.watch(assetAccountsProvider).value ?? [];
  final totals = <String, double>{};
  for (final account in accounts) {
    final code = account.attributes.currencyCode ?? '';
    final balance =
        double.tryParse(account.attributes.currentBalance ?? '') ?? 0;
    totals[code] = (totals[code] ?? 0) + balance;
  }
  return [
    for (final entry in totals.entries) CurrencyTotal(entry.key, entry.value),
  ];
});
