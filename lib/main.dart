import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart'; 

import 'providers/favorites_provider.dart';
import 'screens/animal_list_screen.dart';
import 'screens/favorites_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FavoritesProvider(),
      child: MaterialApp(
        title: 'Catálogo de Gatos Únicos',
        debugShowCheckedModeBanner: false,
        
        // --- ESTILOS Y TEMAS (ThemeData Simplificado) ---
        theme: ThemeData(
          // Definimos la fuente Poppins (si tienes el paquete instalado)
          fontFamily: GoogleFonts.poppins().fontFamily, 
          
          // --- TEMA SIMPLE: AZUL ---
          // Usamos un esquema de color simple basado en un color primario
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 99, 11, 199), // Color principal (azul oscuro)
            secondary: const Color.fromARGB(255, 3, 253, 211), // Color de acento (rosa)
          ),
          
          // Estilo de AppBar (usará el color principal de colorScheme)
          appBarTheme: const AppBarTheme(
            foregroundColor: Color.fromARGB(255, 255, 0, 0),
            elevation: 8, 
            titleTextStyle: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Estilo de Iconos
          iconTheme: const IconThemeData(
            color: Color.fromARGB(255, 31, 236, 24), // Color primario para iconos generales
          ),

          // Estilo de Tarjetas
          cardTheme: CardThemeData(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.0),
                topRight: Radius.circular(15.0),
              ),
            ),
            margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          ),

          // Estilo de Texto
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.black),
            bodyMedium: TextStyle(color: Colors.black54),
          ),
        ),

        initialRoute: '/', 
        routes: { 
          '/': (context) => const AnimalListScreen(), 
          '/favorites': (context) => const FavoritesScreen(), 
        }, 
      ), 
    ); 
  } 
}
