import 'package:flutter/material.dart';
import '../models/animal_model.dart'; // <--- ESTA LÍNEA ES CRÍTICA

class FavoritesProvider with ChangeNotifier { 
  // Ahora usa el tipo Animal importado
  final List<Animal> _favorites = []; 
 
  List<Animal> get favorites => _favorites; 
 
  void toggleFavorite(Animal animal) { 
    if (_favorites.contains(animal)) { 
      _favorites.remove(animal); 
    } else { 
      _favorites.add(animal); 
    } 
    notifyListeners(); 
  } 
 
  bool isFavorite(Animal animal) { 
    return _favorites.contains(animal); 
  } 
}
