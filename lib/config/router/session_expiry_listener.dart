import 'dart:async';

import 'package:examy_app/config/di/di.dart';
import 'package:examy_app/config/router/app_router.dart';
import 'package:examy_app/config/router/app_routes.dart';
import 'package:examy_app/config/services/session_manager.dart';
import 'package:examy_app/core/constants/ui_strings.dart';
import 'package:material_ui/material_ui.dart';

/// Sits above the router, so the one place that hears "the session died" is
/// also the one place that answers it: a line saying why, then the sign-in
/// page as the only route left. Screens below never see the redirect.
class SessionExpiryListener extends StatefulWidget {
  const SessionExpiryListener({super.key, required this.child});

  final Widget child;

  @override
  State<SessionExpiryListener> createState() => _SessionExpiryListenerState();
}

class _SessionExpiryListenerState extends State<SessionExpiryListener> {
  late final StreamSubscription<String> _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = getIt<SessionManager>().sessionExpiredStream.listen(
      (_) => _onSessionExpired(),
    );
  }

  void _onSessionExpired() {
    if (!mounted) return;
    // Already there: the screen he is on is the one he would be sent to, so
    // there is nothing to replace and nothing to announce.
    if (_currentPath == AppRoutes.signIn) return;

    final messenger = ScaffoldMessenger.of(context);
    appRouter.go(AppRoutes.signIn);

    // After the frame that moved him, so a screen's own error message for the
    // failed call cannot land on top of the sentence that explains it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !messenger.mounted) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text(AppStrings.sessionExpired)),
        );
    });
  }

  String get _currentPath =>
      appRouter.routerDelegate.currentConfiguration.uri.path;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
