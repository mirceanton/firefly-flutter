import 'package:firefly_api_client/firefly_api_client.dart';

/// Human-readable label for an asset account's role — null for non-asset
/// accounts (expense/revenue accounts have no role).
String accountRoleLabel(AccountRoleProperty role) {
  if (role == AccountRoleProperty.defaultAsset) return 'Default account';
  if (role == AccountRoleProperty.savingAsset) return 'Savings';
  if (role == AccountRoleProperty.sharedAsset) return 'Shared';
  if (role == AccountRoleProperty.ccAsset) return 'Credit card';
  if (role == AccountRoleProperty.cashWalletAsset) return 'Cash wallet';
  return role.name;
}
