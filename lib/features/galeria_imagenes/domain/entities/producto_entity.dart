
class ImagenEntity {
  final int id;
  final String nombre;
  final double precio;
  final String descripcion;
  final String url;
  final DateTime? fechaSubida;

  ImagenEntity({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.descripcion,
    required this.url,
    this.fechaSubida,
  });


  String get precioFormateado {
    return '\$${precio.toStringAsFixed(2)}';
  }


  bool get tieneDescripcion {
    return descripcion.isNotEmpty;
  }
}