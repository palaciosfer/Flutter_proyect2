import 'dart:convert';
import '../models/producto_model.dart';
import 'package:proyecto2/core/network/http_client.dart';
import 'package:proyecto2/core/utils/constantes.dart';


class ImagenRemoteDatasource {
  final HttpClient httpClient;


  ImagenRemoteDatasource({required this.httpClient});


  Future<List<ImagenModel>> obtenerImagenes() async {
    try {

      final url = '${Constantes.baseUrl}${Constantes.apiImages}';

      final response = await httpClient.get(url);


      if (response.statusCode == 200) {

        final jsonData = jsonDecode(response.body);


        final List imagesList = jsonData['images'] ?? [];


        return imagesList
            .map((json) => ImagenModel.fromJson(json))
            .toList();
      } else {
        throw Exception('Error al obtener imágenes: ${response.statusCode}');
      }
    } catch (e) {
      print(' Error en datasource GET: $e');
      throw Exception('No se pudieron cargar las imágenes');
    }
  }


  Future<ImagenModel> subirImagen({
    required String nombre,
    required double precio,
    required String descripcion,
    required String imagenPath,
  }) async {
    try {
      final url = '${Constantes.baseUrl}${Constantes.apiImages}/upload';

      final fields = {
        'nombre': nombre,
        'precio': precio.toString(),
        'descripcion': descripcion,
      };

      final streamedResponse = await httpClient.postMultipart(
        url,
        fields,
        imagenPath,
        'image',
        contentType: 'image/jpeg',
      );


      final response = await streamedResponse.stream.bytesToString();

      if (streamedResponse.statusCode == 200) {
        final jsonData = jsonDecode(response);
        return ImagenModel.fromJson(jsonData['image']);
      } else {
        throw Exception('Error al subir imagen: ${streamedResponse.statusCode}');
      }
    } catch (e) {
      print(' Error en datasource POST: $e');
      throw Exception('No se pudo subir la imagen');
    }
  }

  Future<void> eliminarImagen(int id) async {
    try {
      final url = '${Constantes.baseUrl}${Constantes.apiImages}/$id';


      final response = await httpClient.delete(url);

      if (response.statusCode != 200) {
        throw Exception('Error al eliminar imagen: ${response.statusCode}');
      }

      print(' Imagen $id eliminada correctamente');
    } catch (e) {
      print(' Error en datasource DELETE: $e');
      throw Exception('No se pudo eliminar la imagen');
    }
  }
}