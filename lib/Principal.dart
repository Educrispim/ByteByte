import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/paginaInicial.dart';
import 'package:projetoflutteraula02/favoritosEstado.dart';

class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritosEstado = FavoritosEstado();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF7F5EE),
      ),
      home: PaginaInicial(favoritosEstado: favoritosEstado),
    );
  }
}
