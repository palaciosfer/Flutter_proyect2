
import '../entities/producto_entity.dart';
import '../repositories/producto_repository.dart';

class SubirImagenUseCase {
  final ImagenRepository repository;

  SubirImagenUseCase(this.repository);

  Future<ImagenEntity> execute({
    required String nombre,
    required double precio,
    required String descripcion,
    required String imagenPath,
  }) async {
    if (nombre.trim().isEmpty) {
      throw Exception('El nombre no puede estar vacío');
    }

    if (precio <= 0) {
      throw Exception('El precio debe ser mayor a 0');
    }

    try {
      final imagen = await repository.subirImagen(
        nombre: nombre,
        precio: precio,
        descripcion: descripcion,
        imagenPath: imagenPath,
      );
      return imagen;
    } catch (e) {
      print('Error en UseCase subirImagen: $e');
      rethrow;
    }
  }
}