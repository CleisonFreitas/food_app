import 'package:flutter_debouncer/flutter_debouncer.dart';

class DebouncerContent extends Debouncer {
  static const Duration fixedDuration = Duration(milliseconds: 300);

  @override
  void debounce({
    Duration? duration,
    required Function() onDebounce,
    BehaviorType type = BehaviorType.trailingEdge,
  }) {
    super.debounce(
      duration: fixedDuration,
      onDebounce: onDebounce,
      type: type,
    );
  }
}
