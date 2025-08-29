
import 'dart:convert';
import 'package:http/http.dart' as http;

class NapsterService {
  final String apiKey = "YOUR_API_KEY"; // 🔑 ഇവിടെ നിന്റെ key ഇടുക

  Future<List<Map<String, dynamic>>> fetchTopTracks() async {
    final url = Uri.parse(
        "https://api.napster.com/v2.2/tracks/top?apikey=$apiKey&limit=10");

    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return List<Map<String, dynamic>>.from(data['tracks']);
    } else {
      throw Exception("Failed to load tracks");
    }
  }
}
