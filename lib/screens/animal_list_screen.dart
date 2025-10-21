import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart'; 
 
import '../models/animal_model.dart'; 
import '../providers/favorites_provider.dart'; 
import '../services/animal_api_service.dart'; 
 
// Convertido a StatefulWidget para poder usar AnimationController
class AnimalListScreen extends StatefulWidget { 
  const AnimalListScreen({super.key}); 
  
  @override
  State<AnimalListScreen> createState() => _AnimalListScreenState();
}

// SingleTickerProviderStateMixin necesario para el AnimationController
class _AnimalListScreenState extends State<AnimalListScreen> with SingleTickerProviderStateMixin {
  
  // --- ANIMACIÓN BÁSICA ---
  late AnimationController _animationController;
  
  @override
  void initState() {
    super.initState();
    // Controlador de animación para el efecto de "pop" (escala)
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Función para iniciar la animación (forward) y luego revertirla (reverse)
  void _animateFavorite() {
    _animationController.forward(from: 0.0).then((_) {
      _animationController.reverse();
    });
  }

  @override 
  Widget build(BuildContext context) { 
    // Usamos context.watch/Provider.of para escuchar los cambios en los favoritos
    final favoritesProvider = Provider.of<FavoritesProvider>(context); 
    final colorScheme = Theme.of(context).colorScheme;
 
    return Scaffold(   
      appBar: AppBar( 
        title: const Text('Catálogo de Gatos Únicos'),
        actions: [ 
          IconButton( 
            // Ícono mejorado, usa el color del tema
            icon: const Icon(Icons.favorite_rounded, size: 28),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            }, 
          ),
          const SizedBox(width: 8), 
        ], 
      ), 
      body: FutureBuilder<List<Animal>>(       
        // Llama al servicio para obtener las imágenes de la API
        future: AnimalApiService().fetchAnimals(), 
        builder: (context, snapshot) { 
          if (snapshot.connectionState == ConnectionState.waiting) { 
            return Center(child: CircularProgressIndicator(color: colorScheme.secondary)); // Usa color de acento para la carga
          } else if (snapshot.hasError) { 
            return Center(child: Text('Error al cargar: ${snapshot.error}', style: TextStyle(color: colorScheme.error, fontSize: 16))); 
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) { 
            return const Center(child: Text('No se encontraron imágenes.', style: TextStyle(fontSize: 18)));
          } else { 
            final animals = snapshot.data!; 
            return GridView.builder(     
              padding: const EdgeInsets.all(12.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount( 
                crossAxisCount: 2,
                crossAxisSpacing: 16.0, 
                mainAxisSpacing: 16.0, 
              ), 
              itemCount: animals.length,
              itemBuilder: (context, index) { 
                final animal = animals[index];
                final isFavorite = favoritesProvider.isFavorite(animal);
 
                return Card(
                  clipBehavior: Clip.antiAlias, // Asegura que la imagen se recorte con el borde de la tarjeta
                  child: Stack( 
                    fit: StackFit.expand, 
                    children: [ 
                      Image.network(     
                        animal.imageUrl,
                        fit: BoxFit.cover,
                        // Builder para mostrar un indicador de carga mientras la imagen descarga
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2, 
                              color: colorScheme.primary
                            )
                          );
                        },
                        // Builder para manejar errores de carga de imagen
                        errorBuilder: (context, error, stackTrace) => const Center(
                          child: Icon(Icons.image_not_supported_rounded, size: 48, color: Colors.grey)
                        ), 
                      ), 
                      
                      // Contenedor para el icono (mejora el contraste)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          // Gradiente sutil para mejorar la visibilidad del icono sobre cualquier imagen
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.black54, Colors.transparent],
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                            ),
                            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(15))
                          ),
                          // --- Animación de Escala (ScaleTransition) ---
                          child: ScaleTransition(
                            // La animación se ejecuta con el controlador
                            scale: Tween(begin: 1.0, end: 1.3).animate(_animationController),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: Icon( 
                                isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                color: isFavorite ? colorScheme.secondary : Colors.white, // Usa color de acento (rosa)
                                size: 30, 
                              ), 
                              onPressed: () { 
                                // Ejecuta la animación solo al añadir a favoritos (cuando no era favorito)
                                if (!isFavorite) {
                                  _animateFavorite();
                                }
                                favoritesProvider.toggleFavorite(animal);
                              }, 
                            ),
                          ),
                        ), 
                      ), 
                    ], 
                  ), 
                ); 
              }, 
            ); 
          } 
        }, 
      ), 
    ); 
  } 
}
