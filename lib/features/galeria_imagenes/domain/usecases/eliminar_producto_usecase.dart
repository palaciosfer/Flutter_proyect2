
import '../repositories/producto_repository.dart';

class EliminarImagenUseCase {
  final ImagenRepository repository;

  EliminarImagenUseCase(this.repository);


  Future<void> execute(int id) async {

    if (id <= 0) {
      throw Exception('ID inválido');
    }

    try {
      await repository.eliminarImagen(id);
      print(' UseCase: Imagen $id eliminada');
    } catch (e) {
      print(' Error en UseCase eliminarImagen: $e');
      rethrow;
    }
  }
}