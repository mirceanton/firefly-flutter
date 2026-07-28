import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final _connectivityProvider = Provider<Connectivity>((ref) => Connectivity());

/// Emits whenever the device's connectivity changes. Values are lists
/// because a device can have more than one active interface at once (e.g.
/// wifi + cellular); "online" is anything other than exactly `[none]`.
final connectivityStreamProvider = StreamProvider<List<ConnectivityResult>>((
  ref,
) {
  return ref.watch(_connectivityProvider).onConnectivityChanged;
});

bool isOnline(List<ConnectivityResult> results) =>
    results.any((r) => r != ConnectivityResult.none);
