import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/paginaInicial.dart';

class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const PaginaInicial(),
    );
  }
}
