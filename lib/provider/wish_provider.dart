import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/wish_local_data.dart';
import '../data/wish_remote_service.dart';

// final wishProvider = FutureProvider.family<List<String>, String>((ref, category) async {
//   final connectivity = await Connectivity().checkConnectivity();
//
//   if (connectivity == ConnectivityResult.none) {
//     return WishLocalData.getWishes(category);
//   }
//
//   try {
//     final remoteWishes = await fetchWishesFromAPI(category);
//     if (remoteWishes.isNotEmpty) {
//       return remoteWishes;
//     }
//     return WishLocalData.getWishes(category);
//   } catch (_) {
//     return WishLocalData.getWishes(category);
//   }
// });


final wishProvider = FutureProvider.family<List<String>, String>((ref, category) async {
  final connectivity = await Connectivity().checkConnectivity();
  print("🔌 Connectivity: $connectivity");

  if (connectivity == ConnectivityResult.none) {
    print("📴 No internet. Loading static wishes for $category.");
    return WishLocalData.getWishes(category);
  }

  try {
    print("🌐 Fetching dynamic wishes for $category...");
    final wishes = await fetchWishesFromAPI(category);

    if (wishes.isNotEmpty) {
      print("✅ Loaded ${wishes.length} dynamic wishes.");
      return wishes;
    } else {
      print("⚠️ Empty API result. Falling back to local wishes.");
      return WishLocalData.getWishes(category);
    }
  } catch (e) {
    print("❌ API error: $e. Using local wishes instead.");
    return WishLocalData.getWishes(category);
  }
});

