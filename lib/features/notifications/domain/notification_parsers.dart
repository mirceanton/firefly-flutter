import '../../../core/storage/notification_review_storage.dart';
import 'capture_record.dart';
import 'parsed_notification_event.dart';

const _revolutPackage = 'com.revolut.revolut';
const _raiffeisenPackage = 'ro.raiffeisen.smartmobile';
const _googleWalletPackage = 'com.google.android.apps.walletnfcrel';

/// Parses one captured notification into what it says about a purchase, or
/// null when it isn't a transaction notification at all (a low-balance
/// warning, an unrecognized package, ...). Packages without a parser here
/// simply produce nothing — tracking a new app before writing its parser is
/// inert, not an error.
///
/// Every text field of the notification is tried in turn (see
/// [CaptureRecord.bodies]), so a message that only made it into `bigText`
/// or a bundled notification's `textLines` still gets picked up.
ParsedNotificationEvent? parseNotification(CaptureRecord record) {
  final parse = switch (record.package) {
    _revolutPackage => _parseRevolut,
    _raiffeisenPackage => _parseRaiffeisen,
    _googleWalletPackage => _parseGoogleWallet,
    _ => null,
  };
  if (parse == null) return null;
  for (final body in record.bodies) {
    final event = parse(record, body);
    if (event != null) return event;
  }
  return null;
}

/// An amount as these apps print it: either with comma thousands
/// separators ("1,234.50", "2,500") or without ("12.50", "4"). Commas are
/// only accepted in proper groups of three so trailing punctuation
/// ("RON60.00.") can't leak into the number.
const _amount = r'(\d{1,3}(?:,\d{3})+(?:\.\d+)?|\d+(?:\.\d+)?)';

double? _parseAmount(String raw) => double.tryParse(raw.replaceAll(',', ''));

// Message shapes seen from Revolut:
//   domestic: "<emoji> You spent RON<amount>\nRON balance: RON<balance>"
//   foreign:  "<emoji> Paid $<amount> (RON<amount>) at <merchant>\n
//              RON Balance: RON<balance>"
// The foreign shape's original amount can be in any currency ("€12.00",
// "£3", ...); only the RON amount in parentheses matters. Note "RON
// balance" vs "RON Balance" — Revolut capitalizes it differently between
// the two shapes, so the balance match is case-insensitive.
final _revolutForeignAmount = RegExp(r'Paid \S+ \(RON\s?' + _amount + r'\)');
final _revolutPaidAmount = RegExp(r'Paid RON\s?' + _amount);
final _revolutDomesticAmount = RegExp(r'You spent RON\s?' + _amount);
final _revolutBalance = RegExp(
  r'RON balance: RON\s?' + _amount,
  caseSensitive: false,
);

ParsedNotificationEvent? _parseRevolut(CaptureRecord record, String body) {
  final match =
      _revolutForeignAmount.firstMatch(body) ??
      _revolutPaidAmount.firstMatch(body) ??
      _revolutDomesticAmount.firstMatch(body);
  if (match == null) return null;

  final amount = _parseAmount(match.group(1)!);
  if (amount == null) return null;

  final balanceMatch = _revolutBalance.firstMatch(body);
  final balance = balanceMatch != null
      ? _parseAmount(balanceMatch.group(1)!)
      : null;

  return ParsedNotificationEvent(
    timestamp: record.timestamp,
    amount: amount,
    merchant: record.title?.trim(),
    balance: balance,
    account: NotificationSourceAccount.revolut,
    isPrimaryMerchantSource: true,
  );
}

// "Ai efectuat o tranzactie in valoare de <amount> RON cu cardul tau de
// debit ***<last4>" — never includes a merchant name. Amounts mix
// comma-as-thousands ("1,000" = 1000) with plain decimals ("12.50") in the
// same field, so commas are always stripped rather than treated as a
// decimal separator.
final _raiffeisenAmount = RegExp(
  r'tranzactie in valoare de ' + _amount + r'\s?RON',
);

ParsedNotificationEvent? _parseRaiffeisen(CaptureRecord record, String body) {
  final match = _raiffeisenAmount.firstMatch(body);
  if (match == null) return null;

  final amount = _parseAmount(match.group(1)!);
  if (amount == null) return null;

  return ParsedNotificationEvent(
    timestamp: record.timestamp,
    amount: amount,
    account: NotificationSourceAccount.raiffeisen,
  );
}

// "RON<amount> with ERRO - Ticket Restaurant_Google ••<last4>" /
// "RON<amount> with Revolut" — fires for every tap-to-pay across every
// card, including the meal-voucher card, which has no banking app of its
// own. The trailing
// label says which underlying source paid, used to resolve [account]; an
// unrecognized label still produces an event (account left null) rather
// than being dropped, since it's still a real charge.
//
// Matched per line rather than against the whole body, so an extra line
// Wallet appends doesn't stop the match.
final _walletAmountAndLabel = RegExp(
  r'^RON\s?' + _amount + r' with (.+)$',
  multiLine: true,
);

ParsedNotificationEvent? _parseGoogleWallet(CaptureRecord record, String body) {
  final match = _walletAmountAndLabel.firstMatch(body);
  if (match == null) return null;

  final amount = _parseAmount(match.group(1)!);
  if (amount == null) return null;

  final label = match.group(2)!.trim();
  final lowerLabel = label.toLowerCase();
  NotificationSourceAccount? account;
  if (lowerLabel.contains('revolut')) {
    account = NotificationSourceAccount.revolut;
  } else if (lowerLabel.contains('raiffeisen')) {
    account = NotificationSourceAccount.raiffeisen;
  } else if (lowerLabel.contains('ticket restaurant')) {
    account = NotificationSourceAccount.ticketRestaurant;
  }

  return ParsedNotificationEvent(
    timestamp: record.timestamp,
    amount: amount,
    merchant: record.title?.trim(),
    account: account,
    rawSourceLabel: label,
  );
}
