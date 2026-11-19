import 'package:flutter/material.dart';

class PaginaExplorar extends StatelessWidget {
  const PaginaExplorar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF3e8948),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Categorias',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _cartaoCategoria('Massas', Icons.dinner_dining),
                _cartaoCategoria('Sopas', Icons.soup_kitchen),
                _cartaoCategoria('Bolos', Icons.cake),
                _cartaoCategoria('Saladas', Icons.eco),
                _cartaoCategoria('Carnes', Icons.set_meal),
                _cartaoCategoria('Bebidas', Icons.local_drink),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'Mais populares',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _cartaoPopular('Pizza Margherita', '30 min'),
            const SizedBox(height: 16),
            _cartaoPopular('Sopa de Legumes', '45 min'),
          ],
        ),
      ),
    );
  }

  Widget _cartaoCategoria(String nome, IconData icone) {
    return Container(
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icone, size: 48, color: Color(0xFF3e8948)),
          const SizedBox(height: 8),
          Text(
            nome,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _cartaoPopular(String nome, String tempo) {
    return Container(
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
        ],
      ),
    );
  }
}
