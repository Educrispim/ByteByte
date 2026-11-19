import 'package:flutter/material.dart';

class PaginaFavoritos extends StatelessWidget {
  const PaginaFavoritos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoritos', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF3e8948),
      ),
      body: ListView(
        clipBehavior: Clip.none,
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 12),
          _cartaoFavorito('Pizza Margherita', '30 min'),
          const SizedBox(height: 12),
          _cartaoFavorito('Sopa de Legumes', '45 min'),
          const SizedBox(height: 12),
          _cartaoFavorito('Bolo de Cenoura', '50 min'),
        ],
      ),
    );
  }

  Widget _cartaoFavorito(String nome, String tempo) {
    return Container(
      clipBehavior: Clip.none,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.zero,
        border: Border.all(color: Colors.black, width: 2.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0xff1E352F),
            blurRadius: 0,
            offset: Offset(6, 5),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            color: Colors.grey[300],
            child: const Icon(Icons.image, color: Colors.grey),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nome,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 14, color: Colors.black54),
                    const SizedBox(width: 4),
                    Text(
                      tempo,
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.favorite, color: Color(0xFF3e8948)),
        ],
      ),
    );
  }
}
