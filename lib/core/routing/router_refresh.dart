import 'dart:async';
import 'package:flutter/foundation.dart';

/// Adaptador estándar para usar un Stream como refreshListenable en GoRouter.
class RouterRefreshStream extends ChangeNotifier {
  final Stream _stream;
  late final StreamSubscription _subscription;

  RouterRefreshStream(Stream stream) : _stream = stream {
    _subscription = _stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
