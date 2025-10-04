import 'package:flutter/foundation.dart';
import '../../domain/entities/producto_entity.dart';
import '../../domain/usecases/obtener_producto_usecase.dart';
import '../../domain/usecases/subir_producto_usecase.dart';
import '../../domain/usecases/eliminar_producto_usecase.dart';
import '../../data/repositories/producto_repository_impl.dart';
import '../../data/datasources/producto_remote_datasource.dart';


import 'package:proyecto2/core/network/http_client.dart';



class ImagenProvider with ChangeNotifier {

  late final ObtenerImagenesUseCase _obtenerImagenesUseCase;
  late final SubirImagenUseCase _subirImagenUseCase;
  late final EliminarImagenUseCase _eliminarImagenUseCase;


  List<ImagenEntity> _imagenes = [];
  List<ImagenEntity> get imagenes => _imagenes;


  bool _isLoading = false;
  bool get isLoading => _isLoading;


  String? _errorMessage;
  String? get errorMessage => _errorMessage;


  ImagenProvider() {

    final httpClient = HttpClient();
    final datasource = ImagenRemoteDatasource(httpClient: httpClient);
    final repository = ImagenRepositoryImpl(remoteDatasource: datasource);

    _obtenerImagenesUseCase = ObtenerImagenesUseCase(repository);
    _subirImagenUseCase = SubirImagenUseCase(repository);
    _eliminarImagenUseCase = EliminarImagenUseCase(repository);

    cargarImagenes();
  }

  Future<void> cargarImagenes() async {
    _setLoading(true);
    _clearError();

    try {
      print(' Cargando imágenes...');
      _imagenes = await _obtenerImagenesUseCase.execute();
      print(' ${_imagenes.length} imágenes cargadas');
    } catch (e) {
      print(' Error al cargar imágenes: $e');
      _errorMessage = 'No se pudieron cargar las imágenes';
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> subirImagen({
    required String nombre,
    required double precio,
    required String descripcion,
    required String imagenPath,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      print(' Subiendo imagen...');

      final nuevaImagen = await _subirImagenUseCase.execute(
        nombre: nombre,
        precio: precio,
        descripcion: descripcion,
        imagenPath: imagenPath,
      );

      _imagenes.insert(0, nuevaImagen);

      print(' Imagen subida exitosamente');
      _setLoading(false);
      return true;
    } catch (e) {
      print(' Error al subir imagen: $e');
      _errorMessage = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<bool> eliminarImagen(int id) async {
    _clearError();

    try {
      print(' Eliminando imagen $id...');

      await _eliminarImagenUseCase.execute(id);

      _imagenes.removeWhere((img) => img.id == id);

      print(' Imagen eliminada');
      notifyListeners();
      return true;
    } catch (e) {
      print(' Error al eliminar: $e');
      _errorMessage = 'No se pudo eliminar la imagen';
      notifyListeners();
      return false;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void clearError() {
    _clearError();
    notifyListeners();
  }
}