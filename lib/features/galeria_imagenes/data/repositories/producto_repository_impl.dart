import '../../domain/entities/producto_entity.dart';
import '../../domain/repositories/producto_repository.dart';
import '../datasources/producto_remote_datasource.dart';


class ImagenRepositoryImpl implements ImagenRepository {
  final ImagenRemoteDatasource remoteDatasource;


  ImagenRepositoryImpl({required this.remoteDatasource});

  @override
  Future<List<ImagenEntity>> obtenerImagenes() async {
    try {

      final imagenes = await remoteDatasource.obtenerImagenes();


      return imagenes;
    } catch (e) {
      print('Error en repositorio obtenerImagenes: $e');
      rethrow;
    }
  }

  @override
  Future<ImagenEntity> subirImagen({
    required String nombre,
    required double precio,
    required String descripcion,
    required String imagenPath,
  }) async {
    try {

      final imagen = await remoteDatasource.subirImagen(
        nombre: nombre,
        precio: precio,
        descripcion: descripcion,
        imagenPath: imagenPath,
      );

      return imagen;
    } catch (e) {
      print(' Error en repositorio subirImagen: $e');
      rethrow;
    }
  }

  @override
  Future<void> eliminarImagen(int id) async {
    try {

      await remoteDatasource.eliminarImagen(id);
    } catch (e) {
      print(' Error en repositorio eliminarImagen: $e');
      rethrow;
    }
  }
}