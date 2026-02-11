import 'package:flutter/material.dart';

void main() => runApp(const AppBurgerKing());

class AppBurgerKing extends StatelessWidget {
  const AppBurgerKing({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LosBurgers(),
    );
  }
}

class LosBurgers extends StatelessWidget {
  const LosBurgers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. AppBar (Lo que ya tienes en tu imagen)
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Burger King",
          style: TextStyle(color: Colors.orange),
        ),
        backgroundColor: Colors.black,
        leading: const Icon(Icons.restaurant_menu, color: Colors.orange),
        actions: [
          IconButton(
            icon: const Icon(Icons.build, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.emergency, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      // 2. Body (Aquí es donde agregamos las tarjetas)
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _crearTarjeta(
            "Hamburguesa Clásica",
            "Con queso y tocino",
            "https://raw.githubusercontent.com/DiazGallegos/Imagenes-para-flutter-6to-I-11-feb-2026./refs/heads/main/burger.jpg",
          ),
          _crearTarjeta(
            "Whopper Jr.",
            "La favorita de todos",
            "https://raw.githubusercontent.com/DiazGallegos/Imagenes-para-flutter-6to-I-11-feb-2026./refs/heads/main/burger%202.png",
          ),
          _crearTarjeta(
            "Combo Familiar",
            "Para compartir en casa",
            "https://raw.githubusercontent.com/DiazGallegos/Imagenes-para-flutter-6to-I-11-feb-2026./refs/heads/main/burger%203.jpg",
          ),
          _crearTarjeta(
            "Papas Supremas",
            "Crujientes y calientes",
            "https://raw.githubusercontent.com/DiazGallegos/Imagenes-para-flutter-6to-I-11-feb-2026./refs/heads/main/burger%204.png",
          ),
        ],
      ),
    );
  }

  // Función para construir cada tarjeta individualmente
  Widget _crearTarjeta(String titulo, String subtitulo, String url) {
    return Card(
      color: const Color.fromARGB(255, 131, 65, 27), // Color de fondo azul
      elevation: 10, // Sombreado
      margin: const EdgeInsets.only(bottom: 20),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(url), // Imagen desde la red
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitulo, style: const TextStyle(color: Colors.black)),
        trailing: const Icon(
          Icons.favorite,
          color: Colors.red, // Icono de like rojo
        ),
      ),
    );
  }
}
