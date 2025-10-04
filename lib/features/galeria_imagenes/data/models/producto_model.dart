import '../../domain/entities/producto_entity.dart';

class ImagenModel extends ImagenEntity {
  ImagenModel({
    required super.id,
    required super.nombre,
    required super.precio,
    required super.descripcion,
    required super.url,
    super.fechaSubida,
  });

  factory ImagenModel.fromJson(Map<String, dynamic> json) {
    return ImagenModel(
      id: json['id'] ?? 0,
      nombre: json['nombre'] ?? '',
      precio: (json['precio'] != null)
          ? double.parse(json['precio'].toString())
          : 0.0,
      descripcion: json['descripcion'] ?? 'Sin descripción',
      url: json['url'] ?? '',
      fechaSubida: json['upload_date'] != null
          ? DateTime.parse(json['upload_date'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'precio': precio,
      'descripcion': descripcion,
      'url': url,
    };
  }

  factory ImagenModel.fromEntity(ImagenEntity entity) {
    return ImagenModel(
      id: entity.id,
      nombre: entity.nombre,
      precio: entity.precio,
      descripcion: entity.descripcion,
      url: entity.url,
      fechaSubida: entity.fechaSubida,
    );
  }
}