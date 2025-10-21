import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart'; 
import '../providers/favorites_provider.dart'; 
import '../models/animal_model.dart'; // Necesario para tipado
 
class FavoritesScreen extends StatelessWidget { 
  const FavoritesScreen({super.key}); 
 
  @override 
  Widget build(BuildContext context) { 
    final colorScheme = Theme.of(context).colorScheme;
    
    return Scaffold( 
      appBar: AppBar( 
        title: const Text('Mis Gatos Favoritos'),// Título moderno
      ), 
      // El Consumer escucha cambios en FavoritesProvider y reconstruye el widget
      body: Consumer<FavoritesProvider>( 
        builder: (context, favoritesProvider, child) { 
          final favoriteAnimals = favoritesProvider.favorites;
          
          if (favoriteAnimals.isEmpty) { 
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.heart_broken_rounded, size: 60, color: colorScheme.secondary.withOpacity(0.6)), // Ícono grande de acento
                  const SizedBox(height: 16),
                  Text(
                    '¡Aún no hay favoritos!', 
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onBackground.withOpacity(0.7)
                    )
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Toca el corazón en el catálogo para empezar.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            );
          } 
          
          return GridView.builder( 
            padding: const EdgeInsets.all(12.0), 
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount( 
              crossAxisCount: 2, 
              crossAxisSpacing: 16.0, 
              mainAxisSpacing: 16.0, 
            ), 
            itemCount: favoriteAnimals.length,
            itemBuilder: (context, index) { 
              final Animal animal = favoriteAnimals[index]; 
              
              return Card( 
                clipBehavior: Clip.antiAlias,
                elevation: 4, // Sombra suave para destacar
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), // Bordes más redondeados
                child: Stack( 
                  fit: StackFit.expand, 
                  children: [ 
                    Image.network( 
                      animal.imageUrl,
                      fit: BoxFit.cover, 
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(child: CircularProgressIndicator(strokeWidth: 2, color: colorScheme.primary));
                      },
                      errorBuilder: (context, error, stackTrace) => const Center(
                        child: Icon(Icons.image_not_supported_rounded, size: 48, color: Colors.grey)
                      ),
                    ), 
                    
                    // Ícono de favorito en la esquina superior derecha
                    Positioned( 
                      right: 8.0, 
                      top: 8.0, 
                      child: Icon( 
                        Icons.favorite_rounded, // Ícono redondeado
                        color: colorScheme.secondary, // Usa el color de acento (rosa)
                        size: 30, 
                      ), 
                    ), 
                  ], 
                ), 
              ); 
            }, 
          ); 
        }, 
      ), 
    ); 
  } 
}
