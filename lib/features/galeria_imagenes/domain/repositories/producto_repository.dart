import '../entities/producto_entity.dart';



abstract class ImagenRepository {

  Future<List<ImagenEntity>> obtenerImagenes();


  Future<ImagenEntity> subirImagen({
    required String nombre,
    required double precio,
    required String descripcion,
    required String imagenPath,
  });


  Future<void> eliminarImagen(int id);
}