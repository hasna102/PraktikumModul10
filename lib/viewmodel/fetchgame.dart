import 'dart:convert';
import 'package:game_app/model/game.dart';
import 'package:http/http.dart' as http;

// ===== Fungsi untuk mengambil daftar game =====
Future<List<Game>> fetchGames() async {
  // Gunakan proxy hanya untuk web
  const String apiUrl =
      'https://cors-anywhere.herokuapp.com/https://www.freetogame.com/api/games';

  final response = await http.get(Uri.parse(apiUrl));

  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    return jsonData.map((item) => Game.fromJson(item)).toList();
  } else {
    throw Exception('Gagal mengambil data game');
  }
}

// ===== Fungsi tambahan untuk mengambil detail game berdasarkan idGame =====
Future<Map<String, dynamic>> fetchDataFromAPI(int idGame) async {
  final response = await http.get(
    Uri.parse('https://www.freetogame.com/api/game?id=$idGame'),
  );

  if (response.statusCode == 200) {
    final jsonData = json.decode(response.body);
    if (jsonData != null && jsonData is Map<String, dynamic>) {
      return jsonData;
    } else {
      throw Exception('Data dari API tidak sesuai dengan yang diharapkan');
    }
  } else {
    throw Exception('Gagal mengambil data dari API');
  }
}
