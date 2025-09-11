import 'package:flutter_riverpod/flutter_riverpod.dart';

final splashProvider = StateNotifierProvider<SplashNotifier, bool>((ref) {
  return SplashNotifier();
});

class SplashNotifier extends StateNotifier<bool> {
  SplashNotifier() : super(false);

  /// Call this method to trigger splash completed
  Future<void> completeSplash() async {
    // Simulate a delay (e.g., loading resources)
    await Future.delayed(const Duration(seconds: 4));
    state = true;  // Splash completed
  }
}
