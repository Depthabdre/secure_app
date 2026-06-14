abstract class OverlayDetector {
  Stream<bool> get onOverlayDetected;
  void initialize();
  void dispose();
}