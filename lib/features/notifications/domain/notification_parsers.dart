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
ParsedNotificationEvent? parseNotification(CaptureRecord record) {
  switch (record.package) {
    case _revolutPackage:
      return _parseRevolut(record);
    case _raiffeisenPackage:
      return _parseRaiffeisen(record);
    case _googleWalletPackage:
      return _parseGoogleWallet(record);
    default:
      return null;
  }
}

// Two message shapes seen from Revolut:
//   domestic: "<emoji> You spent RON<amount>\nRON balance: RON<balance>"
//   foreign:  "<emoji> Paid $<amount> (RON<amount>) at <merchant>\n
//              RON Balance: RON<balance>"
// Note "RON balance" vs "RON Balance" — Revolut capitalizes it differently
// between the two shapes, so the balance match is case-insensitive.
final _revolutForeignAmount = RegExp(r'Paid \$[\d.]+ \(RON([\d.]+)\)');
final _revolutDomesticAmount = RegExp(r'You spent RON([\d.]+)');
final _revolutBalance = RegExp(
  r'RON balance: RON([\d.]+)',
  caseSensitive: false,
);

ParsedNotificationEvent? _parseRevolut(CaptureRecord record) {
  final body = record.body;
  if (body == null) return null;

  final match =
      _revolutForeignAmount.firstMatch(body) ??
      _revolutDomesticAmount.firstMatch(body);
  if (match == null) return null;

  final amount = double.tryParse(match.group(1)!);
  if (amount == null) return null;

  final balanceMatch = _revolutBalance.firstMatch(body);
  final balance = balanceMatch != null
      ? double.tryParse(balanceMatch.group(1)!)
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
  r'tranzactie in valoare de ([\d,]+(?:\.\d+)?) RON',
);

ParsedNotificationEvent? _parseRaiffeisen(CaptureRecord record) {
  final body = record.body;
  if (body == null) return null;

  final match = _raiffeisenAmount.firstMatch(body);
  if (match == null) return null;

  final amount = double.tryParse(match.group(1)!.replaceAll(',', ''));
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
final _walletAmountAndLabel = RegExp(r'^RON([\d.]+) with (.+)$');

ParsedNotificationEvent? _parseGoogleWallet(CaptureRecord record) {
  final body = record.body;
  if (body == null) return null;

  final match = _walletAmountAndLabel.firstMatch(body);
  if (match == null) return null;

  final amount = double.tryParse(match.group(1)!);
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
