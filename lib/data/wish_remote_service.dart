import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<String>> fetchWishesFromAPI(String category) async {
  final baseUrl = 'https://3eae3db5-02d6-48f8-bc3e-9f6522f23124-00-1o8kldj8lqbgp.janeway.replit.dev';
  final url = "$baseUrl/wishes/${category.toLowerCase()}"; // 🔥 Lowercase for backend match

  print("🌐 Trying to fetch from: $url for category: $category");

  try {
    final response = await http.get(Uri.parse(url));
    print("✅ API status: ${response.statusCode}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["success"] == true && data["data"] is List) {
        final List<String> wishes = List<String>.from(data["data"]);
        print("✅ Received wishes: $wishes");
        return wishes;
      } else {
        throw Exception("❌ Invalid response format.");
      }
    } else {
      throw Exception("❌ HTTP error: ${response.statusCode}");
    }
  } catch (e) {
    print("🔥 HTTP error: $e");
    throw Exception('Failed to fetch dynamic wishes');
  }
}

