import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:firefly_flutter/features/notifications/application/notification_review_providers.dart';
import 'package:firefly_flutter/features/notifications/domain/notification_candidate.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  NotificationCandidate candidate({String? merchant}) => NotificationCandidate(
    id: 'revolut_2024-08-02T00:29:34.310Z_60.00',
    timestamp: DateTime.parse('2024-08-02T00:29:34.310Z'),
    amount: 60,
    merchant: merchant,
    account: NotificationSourceAccount.revolut,
    rawSourceLabel: null,
  );

  test('a saved-as-is capture is a withdrawal to the merchant', () {
    final split = candidateTransactionStore(
      candidate(merchant: 'GreenMart'),
      '42',
    ).transactions.single;
    expect(split.type, TransactionTypeProperty.withdrawal);
    expect(split.amount, '60.00');
    expect(split.sourceId, '42');
    expect(split.destinationName, 'GreenMart');
    expect(split.description, 'GreenMart');
    expect(split.date.isUtc, isTrue);
  });

  test('no merchant still produces a valid (non-empty) description', () {
    final split = candidateTransactionStore(
      candidate(),
      '42',
    ).transactions.single;
    expect(split.description, 'Transaction');
    expect(split.destinationName, isNull);
  });
}
