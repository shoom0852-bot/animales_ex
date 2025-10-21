
import 'dart:convert'; 
import 'package:http/http.dart' as http; 
import '../models/animal_model.dart'; 
 
class AnimalApiService { 
  // URL de la API de Cataas que devuelve el JSON con el path de la imagen
  static const _catApiUrl = 'https://cataas.com/cat?json=true'; 
  
  // Base URL para construir la URL completa de la imagen (la API devuelve un path relativo)
  static const _baseUrl = 'https://cataas.com'; 
 
  Future<List<Animal>> fetchAnimals() async { 
    List<Animal> animals = []; 
    // Llama 10 veces para obtener 10 imágenes diferentes
    for (int i = 0; i < 10; i++) { 
      // Usamos una pequeña pausa para no saturar la API con peticiones simultáneas, mejorando la estabilidad
      await Future.delayed(const Duration(milliseconds: 200)); 

      final response = await http.get(Uri.parse(_catApiUrl));
      
      if (response.statusCode == 200) { 
        try {
          final Map<String, dynamic> data = json.decode(response.body); 
          
          final String imageUrlPath = data['url'] as String;
          // Construye la URL completa anteponiendo la URL base si es necesario.
          // Es crucial porque 'url' solo devuelve "/cat/..."
          final String fullImageUrl = imageUrlPath.startsWith('http') 
              ? imageUrlPath 
              : _baseUrl + imageUrlPath;
              
          animals.add(Animal(imageUrl: fullImageUrl));

        } catch (e) {
          // Manejo de error si la decodificación JSON falla
          print('Error al decodificar JSON o falta el campo "url": $e');
        }
      } else {
        // Manejo de error si la llamada HTTP no es exitosa
        print('Error al obtener imagen del gato: ${response.statusCode}');
      }
    } 
    return animals; 
  } 
}