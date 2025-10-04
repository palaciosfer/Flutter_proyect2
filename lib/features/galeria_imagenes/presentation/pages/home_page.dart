import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/producto_provider.dart';
import '../widgets/producto_card.dart';
import '../widgets/loading_widget.dart';
import 'agregar_producto_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ImagenProvider>().cargarImagenes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Galería de Productos',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ImagenProvider>().cargarImagenes();
            },
            tooltip: 'Recargar',
          ),
        ],
      ),

      body: Consumer<ImagenProvider>(
        builder: (context, provider, child) {
          if (provider.errorMessage != null && !provider.isLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 80,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    provider.errorMessage!,
                    style: const TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      provider.cargarImagenes();
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }


          if (provider.isLoading && provider.imagenes.isEmpty) {
            return const LoadingWidget(mensaje: 'Cargando imágenes...');
          }

          if (provider.imagenes.isEmpty) {
            return const EmptyWidget(
              mensaje: 'No hay imágenes.\n¡Sube tu primera imagen!',
              icono: Icons.add_photo_alternate,
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.cargarImagenes(),
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: provider.imagenes.length,
              itemBuilder: (context, index) {
                final imagen = provider.imagenes[index];


                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: ImagenCard(
                    key: ValueKey(imagen.id),
                    imagen: imagen,
                    onDelete: () async {

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Eliminando imagen...'),
                          duration: Duration(seconds: 1),
                        ),
                      );


                      final success = await provider.eliminarImagen(imagen.id);


                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              success
                                  ? 'Imagen eliminada correctamente'
                                  : 'Error al eliminar imagen',
                            ),
                            backgroundColor: success ? Colors.green : Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final resultado = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AgregarImagenPage(),
            ),
          );

          if (resultado == true && context.mounted) {
            context.read<ImagenProvider>().cargarImagenes();
          }
        },
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Agregar'),
      ),
    );
  }
}