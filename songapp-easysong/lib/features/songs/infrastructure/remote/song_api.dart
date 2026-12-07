import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:songapp_easysong/features/songs/infrastructure/remote/song_dto.dart';

class SongApi {
  final String url =
      'https://songapi-fcbahjbha7dabkan.eastus-01.azurewebsites.net/api/songs';

  Future<List<SongDto>> getSongs() async {
    final Uri uri = Uri.parse(url);

    final http.Response response = await http.get(uri);

    if (response.statusCode == HttpStatus.ok) {
      // utf8.decode para respetar tildes y simbolos (ej. el album "÷")
      final Map<String, dynamic> json = jsonDecode(
        utf8.decode(response.bodyBytes),
      );
      final List jsons = json['results'];

      return jsons.map((e) => SongDto.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load songs');
    }
  }
}
