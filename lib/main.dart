import 'package:flutter/material.dart';
import 'security/method_channel_overlay_detector.dart';
import 'widgets/overlay_protection_wrapper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inject the concrete implementation according to Dependency Inversion
  final overlayDetector = MethodChannelOverlayDetector();

  runApp(MyApp(overlayDetector: overlayDetector));
}

class MyApp extends StatelessWidget {
  final MethodChannelOverlayDetector overlayDetector;

  const MyApp({super.key, required this.overlayDetector});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: OverlayProtectionWrapper(
        detector: overlayDetector,
        child: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Secure Application')),
      body: const Center(
        child: Text('Your sensitive content here.'),
      ),
    );
  }
}