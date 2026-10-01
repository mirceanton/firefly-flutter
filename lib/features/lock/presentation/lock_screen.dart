import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/auth/app_lock_providers.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';

/// Shown as a full-screen overlay (see the `builder` in main.dart) whenever
/// app lock is enabled and the current session hasn't been unlocked yet.
/// Drawn on top of the existing screen rather than routed to, so whatever
/// was on screen — and its state — stays put underneath. Doesn't navigate
/// anywhere itself on success; unlocking flips [appUnlockedProvider] and
/// main.dart's overlay just stops rendering.
class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  bool _authenticating = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _authenticate());
  }

  Future<void> _authenticate() async {
    if (_authenticating) return;
    setState(() {
      _authenticating = true;
      _failed = false;
    });
    final ok = await tryAuthenticate(
      ref.read(localAuthProvider),
      reason: 'Unlock FireFly Companion',
    );
    if (!mounted) return;
    setState(() {
      _authenticating = false;
      _failed = !ok;
    });
    if (ok) ref.read(appUnlockedProvider.notifier).unlock();
  }

  Future<void> _disconnect() async {
    await ref.read(authNotifierProvider.notifier).signOut();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/icon/app_logo.png',
                    width: 72,
                    height: 72,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'FireFly Companion is locked',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    _failed
                        ? "Couldn't verify — try again."
                        : 'Verify to continue.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _failed
                          ? colors.expense
                          : colors.text.withValues(alpha: 0.65),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _authenticating ? null : _authenticate,
                      icon: _authenticating
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                              ),
                            )
                          : const Icon(Icons.fingerprint),
                      label: Text(_authenticating ? 'Verifying…' : 'Unlock'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextButton(
                    onPressed: _disconnect,
                    child: const Text("Can't unlock? Disconnect"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
