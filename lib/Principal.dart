import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/paginaInicial.dart';


class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF7F5EE),
      ),
      home: const PaginaInicial(),
    );
  }
}
