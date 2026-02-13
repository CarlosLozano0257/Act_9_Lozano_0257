import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GameshopFilaColumnas(),
    );
  }
}

class GameshopFilaColumnas extends StatelessWidget {
  const GameshopFilaColumnas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Gameshop Carlos',
          style: TextStyle(color: Colors.cyan, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        leading: const Icon(Icons.sports_esports, color: Colors.white),
        actions: const [
          Icon(Icons.videogame_asset, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.catching_pokemon, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            // Fila 1
            Expanded(child: _buildColorRow(Colors.orange, Colors.yellow, 'Oferta PS5', 'Consolas')),
            const SizedBox(height: 15),
            // Fila 2
            Expanded(child: _buildColorRow(Colors.purple, Colors.greenAccent, 'Control Pro', 'Accesorios')),
            const SizedBox(height: 15),
            // Fila 3
            Expanded(child: _buildColorRow(Colors.blue, Colors.red, 'Suscripción', 'Juegos')),
          ],
        ),
      ),
    );
  }

  Widget _buildColorRow(Color color1, Color color2, String texto1, String texto2) {
    return Row(
      children: [
        Expanded(child: _crearContenedor(color1, texto1)),
        const SizedBox(width: 15),
        Expanded(child: _crearContenedor(color2, texto2)),
      ],
    );
  }

  Widget _crearContenedor(Color color, String texto) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(2, 2))
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Fila superior para el icono de 3 puntos
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: const [
              Icon(Icons.more_vert, color: Colors.black),
            ],
          ),
          // Imagen del producto (URL de ejemplo de videojuegos)
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                'https://cdn-icons-png.flaticon.com/512/681/681054.png', // Imagen de un mando/consola
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 5),
          // Texto solicitado: Negro, tamaño 15, Negrita
          Text(
            texto,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}