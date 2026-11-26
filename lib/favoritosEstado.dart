import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/receita.dart';

class FavoritosEstado extends ChangeNotifier {
  final List<Receita> _favoritos = [];

  List<Receita> get favoritos => List.unmodifiable(_favoritos);

  bool isFavorito(int id) {
    return _favoritos.any((receita) => receita.id == id);
  }

  void alternarFavorito(Receita receita) {
    if (isFavorito(receita.id)) {
      _favoritos.removeWhere((r) => r.id == receita.id);
    } else {
      _favoritos.add(receita);
    }
    notifyListeners();
  }

  void removerFavorito(int id) {
    _favoritos.removeWhere((receita) => receita.id == id);
    notifyListeners();
  }
}
