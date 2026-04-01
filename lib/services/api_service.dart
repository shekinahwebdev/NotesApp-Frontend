import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/note.dart';

class ApiService {
  // The domain from railwap app.
  static const String _baseUrl =
      "https://noteapp-production-db45.up.railway.app";

  static dynamic _decodeJsonResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Request failed (${response.statusCode}): ${response.body}',
      );
    }

    if (response.body.isEmpty) {
      return null;
    }

    final contentType = response.headers['content-type'] ?? '';
    if (!contentType.contains('application/json')) {
      throw Exception(
        'Expected JSON response but got "$contentType": ${response.body}',
      );
    }

    return jsonDecode(response.body);
  }

  static Future<void> addNote(Note note) async {
    Uri requestUri = Uri.parse("$_baseUrl/notes/add");
    var response = await http.post(requestUri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(note.toMap())); // Convert from object to map
    var decoded = _decodeJsonResponse(response);
    print(decoded.toString());
  }

  static Future<void> updateNote(Note note) async {
    Uri requestUri = Uri.parse("$_baseUrl/notes/update");
    var response = await http.put(requestUri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(note.toMap()));
    var decoded = _decodeJsonResponse(response);
    print(decoded.toString());
  }

  static Future<void> deleteNote(Note note) async {
    Uri requestUri = Uri.parse("$_baseUrl/notes/delete");
    var response = await http.delete(requestUri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(note.toMap()));
    var decoded = _decodeJsonResponse(response);
    print(decoded.toString());
  }

  static Future<List<Note>> fetchNotes(String userid) async {
    Uri requestUri = Uri.parse("$_baseUrl/notes/list/$userid");
    var response = await http.get(requestUri);
    List decoded = _decodeJsonResponse(response);
    return decoded.map((note) => Note.fromMap(note)).toList();
  }
}
