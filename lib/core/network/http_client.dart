import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart' show MediaType;


class HttpClient {
  Future<http.Response> get(String url) async {
    try {
      print(' GET Request a: $url');
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );
      print(' Respuesta GET: ${response.statusCode}');
      return response;
    } catch (e) {
      print(' Error en GET: $e');
      rethrow;
    }
  }

  Future<http.Response> post(String url, Map<String, dynamic> body) async {
    try {
      print(' POST Request a: $url');
      print(' Body: $body');
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
      print(' Respuesta POST: ${response.statusCode}');
      return response;
    } catch (e) {
      print(' Error en POST: $e');
      rethrow;
    }
  }

  Future<http.Response> delete(String url) async {
    try {
      print('DELETE Request a: $url');
      final response = await http.delete(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );
      print('Respuesta DELETE: ${response.statusCode}');
      return response;
    } catch (e) {
      print(' Error en DELETE: $e');
      rethrow;
    }
  }

  Future<http.StreamedResponse> postMultipart(
      String url,
      Map<String, String> fields,
      String filePath,
      String fieldName,
      {String? contentType}
      ) async {
    try {
      print('POST Multipart a: $url');
      var request = http.MultipartRequest('POST', Uri.parse(url));

      request.fields.addAll(fields);

      request.files.add(await http.MultipartFile.fromPath(
        fieldName,
        filePath,
        contentType: contentType != null ? MediaType.parse(contentType) : null,
      ));

      print('Enviando archivo...');
      return await request.send();
    } catch (e) {
      print(' Error en POST Multipart: $e');
      rethrow;
    }
  }
}