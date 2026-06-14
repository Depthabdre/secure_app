import 'dart:async';
import 'package:flutter/services.dart';
import 'overlay_detector.dart';

class MethodChannelOverlayDetector implements OverlayDetector {
  static const EventChannel _eventChannel = EventChannel('com.example.app/overlay_detection');
  
  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  StreamSubscription? _subscription;

  @override
  Stream<bool> get onOverlayDetected => _controller.stream;

  @override
  void initialize() {
    _subscription = _eventChannel.receiveBroadcastStream().listen(
      (event) {
        if (event is bool) {
          _controller.add(event);
        }
      },
      onError: (error) {
        _controller.addError(error);
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}