import 'package:flutter/material.dart';
import '../security/overlay_detector.dart';

class OverlayProtectionWrapper extends StatefulWidget {
  final Widget child;
  final OverlayDetector detector;

  const OverlayProtectionWrapper({
    super.key, 
    required this.child, 
    required this.detector,
  });

  @override
  State<OverlayProtectionWrapper> createState() => _OverlayProtectionWrapperState();
}

class _OverlayProtectionWrapperState extends State<OverlayProtectionWrapper> {
  bool _isOverlayActive = false;

  @override
  void initState() {
    super.initState();
    widget.detector.initialize();
    widget.detector.onOverlayDetected.listen((isActive) {
      if (mounted && _isOverlayActive != isActive) {
        setState(() {
          _isOverlayActive = isActive;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isOverlayActive) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.security_update_warning_rounded,
                    color: Colors.redAccent,
                    size: 80,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Access Denied',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Please remove or disable any active overlay apps (such as blue light filters, screen recorders, or floating widgets) to continue using the app.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Optionally prompt the user to check settings or try again
                      setState(() {
                        _isOverlayActive = false;
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Try Again'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return widget.child;
  }
}