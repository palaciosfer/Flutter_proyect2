
import '../entities/producto_entity.dart';
import '../repositories/producto_repository.dart';

class ObtenerImagenesUseCase {
  final ImagenRepository repository;

  ObtenerImagenesUseCase(this.repository);

  Future<List<ImagenEntity>> execute() async {
    try {
      final imagenes = await repository.obtenerImagenes();
      return imagenes;
    } catch (e) {
      print(' Error en UseCase obtenerImagenes: $e');
      rethrow;
    }
  }
}