import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/native/notification_capture.dart';
import '../../../core/offline/offline_queue_storage.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../application/notification_review_providers.dart';

/// Opens the capture review pager, optionally focused on one candidate.
void openCaptureReview(
  BuildContext context, {
  String? candidateId,
  bool edit = false,
}) {
  final query = {'focus': ?candidateId, if (edit) 'edit': '1'};
  context.push(Uri(path: '/captures', queryParameters: query).toString());
}

/// Shown over the main tabs while captured transactions are waiting for
/// review: an ink-colored tab with the pending count, opening the review
/// pager. Hidden (and takes no space) when the queue is empty.
class PendingCapturesFab extends ConsumerWidget {
  const PendingCapturesFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!notificationCaptureSupported) return const SizedBox.shrink();
    final count = ref.watch(notificationCandidatesProvider).value?.length ?? 0;
    final colors = context.colors;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (child, animation) => ScaleTransition(
        scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        child: child,
      ),
      child: count == 0
          ? const SizedBox.shrink()
          : Container(
              key: const ValueKey('pending-captures'),
              decoration: BoxDecoration(
                color: colors.text,
                borderRadius: AppRadius.largeBorder,
                boxShadow: AppShadows.md(Theme.of(context).brightness),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: AppRadius.largeBorder,
                  onTap: () => openCaptureReview(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm + 2,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 20,
                          color: colors.bg,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          '$count to review',
                          style: TextStyle(
                            color: colors.bg,
                            fontWeight: FontWeight.w600,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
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

/// Wraps the main tab shell: handles a capture notification that opened
/// the app (cold start, or tapped while it was already running) by pushing
/// the review pager for it, and asks once for Android 13+'s notification
/// permission so captures can actually alert.
///
/// Lives on the shell rather than in main.dart so it only acts once the
/// user is authenticated and past the splash screen — the router would
/// otherwise redirect away from anything pushed during startup.
class CaptureOpenRequestListener extends ConsumerStatefulWidget {
  const CaptureOpenRequestListener({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<CaptureOpenRequestListener> createState() =>
      _CaptureOpenRequestListenerState();
}

class _CaptureOpenRequestListenerState
    extends ConsumerState<CaptureOpenRequestListener> {
  static const _askedForAlertsKey = 'capture_alert_permission_requested';

  @override
  void initState() {
    super.initState();
    if (!notificationCaptureSupported) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handlePendingOpen();
      _maybeRequestAlertPermission();
    });
  }

  Future<void> _handlePendingOpen() async {
    final request = await takePendingCaptureOpen();
    if (request == null || !mounted) return;
    // Make sure the candidate it points at is in the list the pager reads.
    await ref.read(notificationCandidatesProvider.notifier).refresh();
    if (!mounted) return;
    openCaptureReview(
      context,
      candidateId: request.candidateId,
      edit: request.edit,
    );
  }

  /// Only once, and only for someone actually using capture — Android
  /// stops showing its dialog after a couple of refusals anyway, and
  /// Settings has a button for turning alerts on later.
  Future<void> _maybeRequestAlertPermission() async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      if (prefs.getBool(_askedForAlertsKey) ?? false) return;
      final status = await getNotificationCaptureStatus();
      if (!status.listenerAccessGranted || status.alertsEnabled) return;
      if ((await getTrackedPackages()).isEmpty) return;
      await prefs.setBool(_askedForAlertsKey, true);
      await requestCaptureAlertPermission();
    } catch (_) {
      // Purely a convenience prompt — never worth surfacing a failure.
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(captureOpenSignalProvider, (_, _) => _handlePendingOpen());
    return widget.child;
  }
}
