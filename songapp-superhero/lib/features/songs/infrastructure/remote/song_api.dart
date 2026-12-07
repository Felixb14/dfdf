import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:songapp_superhero/features/songs/infrastructure/remote/song_dto.dart';

class SongApi {
  final String baseUrl =
      'https://songapi-fcbahjbha7dabkan.eastus-01.azurewebsites.net/api/songs';

  /// GET /songs -> { "count": 20, "results": [ ... ] }
  Future<List<SongDto>> getSongs() async {
    final Uri url = Uri.parse(baseUrl);
    final http.Response response = await http.get(url);

    if (response.statusCode == HttpStatus.ok) {
      // utf8.decode para respetar tildes y simbolos (ej. el album "÷")
      final jsonResponse = jsonDecode(utf8.decode(response.bodyBytes));
      final List results = jsonResponse['results'];
      return results.map((json) => SongDto.fromJson(json)).toList();
    }
    throw Exception('Failed to load songs');
  }

  /// GET /songs/{id} -> { "id": 1, "title": ..., ... }
  Future<SongDto> getSongById(int id) async {
    final Uri url = Uri.parse('$baseUrl/$id');
    final http.Response response = await http.get(url);

    if (response.statusCode == HttpStatus.ok) {
      return SongDto.fromJson(jsonDecode(utf8.decode(response.bodyBytes)));
    }
    throw Exception('Failed to load song $id');
  }
}
