import 'dart:convert';
import 'package:http/http.dart' as http;

class EndpointRemoteDataSource {
  const EndpointRemoteDataSource({required this.httpClient});

  final http.Client httpClient;

  Future<dynamic> get(String baseUrl, String path) async {
    String sanitizedBase = baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
    String sanitizedPath = path.trim();
    if (!sanitizedPath.startsWith('/')) {
      sanitizedPath = '/$sanitizedPath';
    }
    final Uri uri = Uri.parse('$sanitizedBase$sanitizedPath');
    final http.Response resp = await httpClient.get(
      uri,
      headers: <String, String>{'Accept': 'application/json'},
    );
    final String contentType = resp.headers['content-type'] ?? '';
    if (contentType.contains('application/json')) {
      return jsonDecode(utf8.decode(resp.bodyBytes));
    }
    return utf8.decode(resp.bodyBytes);
  }
}


