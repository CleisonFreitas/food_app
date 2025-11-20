import 'dart:async';
import 'package:flutter/foundation.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  final Stream _stream;
  StreamSubscription? _sub;

  GoRouterRefreshStream(this._stream) {
    final listenable = (!_stream.isBroadcast)
        ? _stream.asBroadcastStream()
        : _stream;
    _sub = (listenable).listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
