import 'package:firefly_flutter/core/storage/notification_review_storage.dart';
import 'package:firefly_flutter/features/notifications/domain/capture_record.dart';
import 'package:firefly_flutter/features/notifications/domain/notification_correlator.dart';
import 'package:firefly_flutter/features/notifications/domain/notification_parsers.dart';
import 'package:flutter_test/flutter_test.dart';

// Fabricated notifications modeled on the real message shapes each app
// sends (verified against real captures during development, but every
// merchant name, amount, card suffix, and timestamp below is invented —
// none of this is real transaction data). The scenario shapes mirror what
// real captures showed: exact-duplicate reposts (lines 9/10, 7/11), empty
// summary notifications (package only, no title/text), a bank notification
// and its Google Wallet counterpart for the same purchase landing a few
// seconds apart, and a meal-voucher card with no banking app of its own.
const _sampleCaptureFile = r'''
{"timestamp":"2024-07-31T16:44:16.331Z","package":"com.revolut.revolut","title":"Insufficient funds 📣","text":"There's not enough in your account for your $50 payment to a saved contact tomorrow. Tap to add money","bigText":"There's not enough in your account for your $50 payment to a saved contact tomorrow. Tap to add money"}
{"timestamp":"2024-07-31T16:45:21.902Z","package":"ro.raiffeisen.smartmobile","title":"RAIFFEISEN BANK","text":"Ai efectuat o tranzactie in valoare de 2,500 RON cu cardul tau de debit ***1234","bigText":"Ai efectuat o tranzactie in valoare de 2,500 RON cu cardul tau de debit ***1234"}
{"timestamp":"2024-07-31T18:53:12.310Z","package":"com.google.android.apps.walletnfcrel","title":"QuickBite Deli","text":"RON35.50 with ERRO - Ticket Restaurant_Google ••1111"}
{"timestamp":"2024-08-01T05:55:23.019Z","package":"ro.raiffeisen.smartmobile","title":"RAIFFEISEN BANK","text":"Ai efectuat o tranzactie in valoare de 5,750 RON cu cardul tau de debit ***1234","bigText":"Ai efectuat o tranzactie in valoare de 5,750 RON cu cardul tau de debit ***1234"}
{"timestamp":"2024-08-01T18:12:48.763Z","package":"com.google.android.apps.walletnfcrel","title":"QuickBite Deli","text":"RON9.20 with ERRO - Ticket Restaurant_Google ••1111"}
{"timestamp":"2024-08-02T00:29:34.310Z","package":"com.revolut.revolut","title":"GreenMart","text":"🛍 You spent RON60.00\nRON balance: RON500.00","bigText":"🛍 You spent RON60.00\nRON balance: RON500.00"}
{"timestamp":"2024-08-02T11:58:07.285Z","package":"com.google.android.apps.walletnfcrel","title":"QuickBite Deli","text":"RON22.75 with ERRO - Ticket Restaurant_Google ••1111"}
{"timestamp":"2024-08-02T11:58:52.179Z","package":"ro.raiffeisen.smartmobile","title":"RAIFFEISEN BANK","text":"Ai efectuat o tranzactie in valoare de 30 RON cu cardul tau de debit ***1234","bigText":"Ai efectuat o tranzactie in valoare de 30 RON cu cardul tau de debit ***1234"}
{"timestamp":"2024-08-02T11:58:58.220Z","package":"com.google.android.apps.walletnfcrel","title":"RideShare App","text":"RON30.00 with Raiffeisen "}
{"timestamp":"2024-08-02T11:58:58.220Z","package":"com.google.android.apps.walletnfcrel","title":"RideShare App","text":"RON30.00 with Raiffeisen "}
{"timestamp":"2024-08-02T11:58:07.285Z","package":"com.google.android.apps.walletnfcrel","title":"QuickBite Deli","text":"RON22.75 with ERRO - Ticket Restaurant_Google ••1111"}
{"timestamp":"2024-08-02T11:59:01.430Z","package":"com.google.android.apps.walletnfcrel"}
{"timestamp":"2024-08-03T06:16:06.819Z","package":"com.revolut.revolut","title":"CityBus","text":"🚌 You spent RON4\nRON balance: RON496.00","bigText":"🚌 You spent RON4\nRON balance: RON496.00"}
{"timestamp":"2024-08-03T06:25:01.145Z","package":"com.revolut.revolut","title":"MetroLine","text":"🚌 You spent RON6\nRON balance: RON490.00","bigText":"🚌 You spent RON6\nRON balance: RON490.00"}
{"timestamp":"2024-08-03T06:25:03.977Z","package":"com.google.android.apps.walletnfcrel","title":"METRO STATION VALIDATOR","text":"RON6.00 with Revolut"}
{"timestamp":"2024-08-03T06:51:53.168Z","package":"com.revolut.revolut","title":"CafeCorner","text":"🍽️ You spent RON18.00\nRON balance: RON472.00","bigText":"🍽️ You spent RON18.00\nRON balance: RON472.00"}
{"timestamp":"2024-08-03T06:51:56.865Z","package":"com.google.android.apps.walletnfcrel","title":"CAFE CORNER BISTRO","text":"RON18.00 with Revolut"}
{"timestamp":"2024-08-03T10:19:53.585Z","package":"ro.raiffeisen.smartmobile","title":"RAIFFEISEN BANK","text":"Ai efectuat o tranzactie in valoare de 9.50 RON cu cardul tau de debit ***1234","bigText":"Ai efectuat o tranzactie in valoare de 9.50 RON cu cardul tau de debit ***1234"}
{"timestamp":"2024-08-03T10:19:59.234Z","package":"com.google.android.apps.walletnfcrel","title":"SUPERMARKET DOWNTOWN","text":"RON9.50 with Raiffeisen "}
{"timestamp":"2024-08-03T14:25:24.844Z","package":"com.revolut.revolut","title":"MetroLine","text":"🚌 You spent RON6\nRON balance: RON400.00","bigText":"🚌 You spent RON6\nRON balance: RON400.00"}
{"timestamp":"2024-08-03T14:25:28.414Z","package":"com.google.android.apps.walletnfcrel","title":"METRO STATION VALIDATOR","text":"RON6.00 with Revolut"}
{"timestamp":"2024-08-03T15:30:07.663Z","package":"com.google.android.apps.walletnfcrel","title":"QuickBite Deli 2","text":"RON40.00 with ERRO - Ticket Restaurant_Google ••1111"}
{"timestamp":"2024-08-04T07:15:47.553Z","package":"com.revolut.revolut","title":"OnlineGrocer","text":"🛒 You spent RON70.00\nRON balance: RON300.00","bigText":"🛒 You spent RON70.00\nRON balance: RON300.00"}
{"timestamp":"2024-08-05T16:59:15.615Z","package":"com.google.android.apps.walletnfcrel","title":"QuickBite Deli 2","text":"RON45.00 with ERRO - Ticket Restaurant_Google ••1111"}
{"timestamp":"2024-08-05T19:41:26.037Z","package":"com.revolut.revolut","title":"DevTool Inc","text":"⚒️ Paid $0.20 (RON1.00) at DevTool Inc\nRON Balance: RON299.00","bigText":"⚒️ Paid $0.20 (RON1.00) at DevTool Inc\nRON Balance: RON299.00"}
{"timestamp":"2024-08-06T06:32:16.289Z","package":"com.google.android.apps.walletnfcrel","title":"QuickBite Deli 2","text":"RON25.00 with ERRO - Ticket Restaurant_Google ••1111"}
{"timestamp":"2024-08-06T06:44:37.934Z","package":"com.revolut.revolut","title":"CityBus","text":"🚌 You spent RON4\nRON balance: RON295.00","bigText":"🚌 You spent RON4\nRON balance: RON295.00"}
{"timestamp":"2024-08-06T06:57:49.106Z","package":"com.revolut.revolut","title":"MetroLine","text":"🚌 You spent RON6\nRON balance: RON289.00","bigText":"🚌 You spent RON6\nRON balance: RON289.00"}
{"timestamp":"2024-08-06T06:57:49.313Z","package":"com.revolut.revolut"}
{"timestamp":"2024-08-06T06:57:51.881Z","package":"com.google.android.apps.walletnfcrel","title":"METRO STATION VALIDATOR","text":"RON6.00 with Revolut"}
{"timestamp":"2024-08-06T09:05:23.595Z","package":"com.revolut.revolut","title":"FavoriteBistro","text":"🍽️ You spent RON55.00\nRON balance: RON234.00","bigText":"🍽️ You spent RON55.00\nRON balance: RON234.00"}
{"timestamp":"2024-08-06T09:05:24.789Z","package":"com.google.android.apps.walletnfcrel","title":"MGMT COMPANY LLC","text":"RON55.00 with Revolut"}
{"timestamp":"2024-08-06T13:45:52.680Z","package":"ro.raiffeisen.smartmobile","title":"RAIFFEISEN BANK","text":"Ai efectuat o tranzactie in valoare de 6 RON cu cardul tau de debit ***1234","bigText":"Ai efectuat o tranzactie in valoare de 6 RON cu cardul tau de debit ***1234"}
{"timestamp":"2024-08-06T13:45:58.405Z","package":"com.google.android.apps.walletnfcrel","title":"METRO STATION VALIDATOR","text":"RON6.00 with Raiffeisen "}
''';

void main() {
  group('parseCaptureFile', () {
    test('drops empty/summary notifications', () {
      final records = parseCaptureFile(_sampleCaptureFile);
      expect(records.any((r) => r.title == null && r.body == null), isFalse);
    });

    test('collapses exact-duplicate reposts', () {
      const dup = '''
{"timestamp":"2024-08-02T11:58:58.220Z","package":"com.google.android.apps.walletnfcrel","title":"RideShare App","text":"RON30.00 with Raiffeisen "}
{"timestamp":"2024-08-02T11:58:58.220Z","package":"com.google.android.apps.walletnfcrel","title":"RideShare App","text":"RON30.00 with Raiffeisen "}
''';
      expect(parseCaptureFile(dup), hasLength(1));
    });

    test('tolerates a truncated trailing line (a partial write caught '
        'mid-append)', () {
      const goodLine =
          r'{"timestamp":"2024-08-02T11:58:58.220Z","package":'
          r'"com.revolut.revolut","title":"GreenMart","text":"You spent '
          r'RON10\nRON balance: RON10"}';
      const truncated = r'{"timestamp":"2024-08-02T12:00:00.000Z","packag';
      final records = parseCaptureFile('$goodLine\n$truncated\n\n');
      expect(records, hasLength(1));
      expect(records.single.title, 'GreenMart');
    });
  });

  group('parseNotification — Revolut', () {
    test('domestic spend', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-02T00:29:34.310Z'),
          package: 'com.revolut.revolut',
          title: 'GreenMart',
          text: '🛍 You spent RON60.00\nRON balance: RON500.00',
        ),
      );
      expect(event, isNotNull);
      expect(event!.amount, closeTo(60.00, 0.001));
      expect(event.merchant, 'GreenMart');
      expect(event.balance, closeTo(500.00, 0.001));
      expect(event.account, NotificationSourceAccount.revolut);
      expect(event.isPrimaryMerchantSource, isTrue);
    });

    test('foreign-currency spend, capitalized "Balance"', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-05T19:41:26.037Z'),
          package: 'com.revolut.revolut',
          title: 'DevTool Inc',
          text:
              '⚒️ Paid \$0.20 (RON1.00) at DevTool Inc\nRON Balance: RON299.00',
        ),
      );
      expect(event, isNotNull);
      expect(event!.amount, closeTo(1.00, 0.001));
      expect(event.merchant, 'DevTool Inc');
      expect(event.balance, closeTo(299.00, 0.001));
    });

    test('a non-transactional warning is not parsed as a transaction', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-07-31T16:44:16.331Z'),
          package: 'com.revolut.revolut',
          title: 'Insufficient funds 📣',
          text:
              "There's not enough in your account for your \$50 payment "
              'to a saved contact tomorrow. Tap to add money',
        ),
      );
      expect(event, isNull);
    });
  });

  group('parseNotification — Raiffeisen', () {
    test('strips the comma thousands separator instead of treating it as a '
        'decimal point', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-07-31T16:45:21.902Z'),
          package: 'ro.raiffeisen.smartmobile',
          title: 'RAIFFEISEN BANK',
          text:
              'Ai efectuat o tranzactie in valoare de 2,500 RON cu '
              'cardul tau de debit ***1234',
        ),
      );
      expect(event, isNotNull);
      expect(event!.amount, closeTo(2500.0, 0.001));
      expect(event.merchant, isNull);
      expect(event.account, NotificationSourceAccount.raiffeisen);
    });

    test('plain decimal amount', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-03T10:19:53.585Z'),
          package: 'ro.raiffeisen.smartmobile',
          title: 'RAIFFEISEN BANK',
          text:
              'Ai efectuat o tranzactie in valoare de 9.50 RON cu '
              'cardul tau de debit ***1234',
        ),
      );
      expect(event!.amount, closeTo(9.50, 0.001));
    });
  });

  group('parseNotification — Google Wallet', () {
    test('resolves the ticket-restaurant meal-voucher source, which has no '
        'banking app of its own', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-07-31T18:53:12.310Z'),
          package: 'com.google.android.apps.walletnfcrel',
          title: 'QuickBite Deli',
          text: 'RON35.50 with ERRO - Ticket Restaurant_Google ••1111',
        ),
      );
      expect(event, isNotNull);
      expect(event!.amount, closeTo(35.50, 0.001));
      expect(event.merchant, 'QuickBite Deli');
      expect(event.account, NotificationSourceAccount.ticketRestaurant);
      expect(event.isPrimaryMerchantSource, isFalse);
    });

    test('trims a trailing-space "with Raiffeisen " label', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-03T10:19:59.234Z'),
          package: 'com.google.android.apps.walletnfcrel',
          title: 'SUPERMARKET DOWNTOWN',
          text: 'RON9.50 with Raiffeisen ',
        ),
      );
      expect(event!.account, NotificationSourceAccount.raiffeisen);
    });

    test(
      'an unrecognized label still produces an event, account left null',
      () {
        final event = parseNotification(
          CaptureRecord(
            timestamp: DateTime.parse('2024-01-01T00:00:00.000Z'),
            package: 'com.google.android.apps.walletnfcrel',
            title: 'SOME SHOP',
            text: 'RON9.99 with Some New Card',
          ),
        );
        expect(event, isNotNull);
        expect(event!.account, isNull);
        expect(event.rawSourceLabel, 'Some New Card');
      },
    );
  });

  group('parseNotification — shapes that used to slip through', () {
    test('Revolut amount with a comma thousands separator', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-10T10:00:00.000Z'),
          package: 'com.revolut.revolut',
          title: 'ElectroShop',
          text: '🛍 You spent RON1,249.99\nRON balance: RON2,000.01',
        ),
      );
      expect(event!.amount, closeTo(1249.99, 0.001));
      expect(event.balance, closeTo(2000.01, 0.001));
    });

    test('Revolut foreign spend in a currency other than USD', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-10T10:00:00.000Z'),
          package: 'com.revolut.revolut',
          title: 'Bakery Wien',
          text: '🥐 Paid €4.20 (RON20.90) at Bakery Wien\nRON Balance: RON100',
        ),
      );
      expect(event!.amount, closeTo(20.90, 0.001));
    });

    test('Revolut "Paid RON… at …" without a conversion', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-10T10:00:00.000Z'),
          package: 'com.revolut.revolut',
          title: 'StreamCo',
          text: 'Paid RON49.99 at StreamCo',
        ),
      );
      expect(event!.amount, closeTo(49.99, 0.001));
    });

    test('Google Wallet amount over a thousand, with an extra line', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-10T10:00:00.000Z'),
          package: 'com.google.android.apps.walletnfcrel',
          title: 'FURNITURE STORE',
          text: 'RON1,200.00 with Revolut\nTap for details',
        ),
      );
      expect(event!.amount, closeTo(1200.00, 0.001));
      expect(event.account, NotificationSourceAccount.revolut);
    });

    test('message only present in bigText', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-10T10:00:00.000Z'),
          package: 'ro.raiffeisen.smartmobile',
          title: 'RAIFFEISEN BANK',
          text: 'Ai efectuat o tranzactie…',
          bigText:
              'Ai efectuat o tranzactie in valoare de 15.30 RON cu cardul '
              'tau de debit ***1234',
        ),
      );
      expect(event!.amount, closeTo(15.30, 0.001));
    });

    test('bundled (InboxStyle) notification read from textLines', () {
      final records = parseCaptureFile(
        r'{"timestamp":"2024-08-10T10:00:00.000Z","package":'
        r'"ro.raiffeisen.smartmobile","title":"RAIFFEISEN BANK","text":'
        r'"2 notificari noi","textLines":["Ai efectuat o tranzactie in '
        r'valoare de 7 RON cu cardul tau de debit ***1234"]}',
      );
      final event = parseNotification(records.single);
      expect(event!.amount, closeTo(7, 0.001));
    });

    test('trailing punctuation does not leak into the amount', () {
      final event = parseNotification(
        CaptureRecord(
          timestamp: DateTime.parse('2024-08-10T10:00:00.000Z'),
          package: 'com.revolut.revolut',
          title: 'Kiosk',
          text: 'You spent RON3.50.',
        ),
      );
      expect(event!.amount, closeTo(3.50, 0.001));
    });
  });

  group('full sample capture file', () {
    final candidates = correlate([
      for (final record in parseCaptureFile(_sampleCaptureFile))
        ?parseNotification(record),
    ]);

    test('correlates a bank notification with its Google Wallet pair into '
        'one candidate', () {
      final rideShare = candidates.firstWhere(
        (c) => c.merchant == 'RideShare App',
      );
      expect(rideShare.account, NotificationSourceAccount.raiffeisen);
      expect(rideShare.amount, closeTo(30.00, 0.001));
    });

    test("prefers the bank app's clean merchant name over Wallet's raw POS "
        'text for the same purchase', () {
      final favoriteBistro = candidates.firstWhere(
        (c) => (c.amount - 55.00).abs() < 0.001,
      );
      expect(favoriteBistro.merchant, 'FavoriteBistro');
      expect(favoriteBistro.account, NotificationSourceAccount.revolut);
    });

    test("fills in Raiffeisen's missing merchant name from Wallet", () {
      final supermarket = candidates.firstWhere(
        (c) => (c.amount - 9.50).abs() < 0.001,
      );
      expect(supermarket.merchant, 'SUPERMARKET DOWNTOWN');
      expect(supermarket.account, NotificationSourceAccount.raiffeisen);
    });

    test('keeps each Wallet-only ticket-restaurant purchase as its own '
        'candidate (no bank-app counterpart exists for that card)', () {
      final ticketRestaurantCandidates = candidates
          .where((c) => c.account == NotificationSourceAccount.ticketRestaurant)
          .toList();
      expect(ticketRestaurantCandidates, hasLength(6));
    });

    test('does not merge same-amount purchases made hours apart', () {
      final cityBusCandidates = candidates
          .where((c) => c.merchant == 'CityBus')
          .toList();
      expect(cityBusCandidates, hasLength(2));
    });

    test('produces the expected total candidate count', () {
      // 29 parseable events (34 raw lines, minus 2 empty summary
      // notifications, minus 2 exact-duplicate reposts, minus 1
      // non-transactional warning) correlate down to 21 candidates: 8
      // bank+Wallet pairs merge into 1 each, 13 events had no correlating
      // pair and stayed as their own candidate.
      expect(candidates, hasLength(21));
    });
  });
}
