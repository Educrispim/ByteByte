import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/receita.dart';
import 'package:projetoflutteraula02/favoritosEstado.dart';
import 'package:projetoflutteraula02/paginaDetalhes.dart';

class PaginaFavoritos extends StatefulWidget {
  final FavoritosEstado favoritosEstado;

  const PaginaFavoritos({super.key, required this.favoritosEstado});

  @override
  State<PaginaFavoritos> createState() => _PaginaFavoritosState();
}

class _PaginaFavoritosState extends State<PaginaFavoritos> {
  @override
  void initState() {
    super.initState();
    widget.favoritosEstado.addListener(_atualizarEstado);
  }

  @override
  void dispose() {
    widget.favoritosEstado.removeListener(_atualizarEstado);
    super.dispose();
  }

  void _atualizarEstado() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final favoritos = widget.favoritosEstado.favoritos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoritos', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF3e8948),
        iconTheme: const IconThemeData(color: Colors.white),
        shape: const Border(
          bottom: BorderSide(color: Colors.black, width: 2.0),
        ),
      ),
      body: favoritos.isEmpty
          ? _construirEstadoVazio()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoritos.length,
              itemBuilder: (context, index) {
                final receita = favoritos[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _cartaoFavorito(receita),
                );
              },
            ),
    );
  }

  Widget _construirEstadoVazio() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.favorite_border, size: 64, color: Colors.black38),
            SizedBox(height: 16),
            Text(
              'Nenhum favorito ainda.',
              style: TextStyle(fontSize: 18, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Adicione receitas aos favoritos para vê-las aqui.',
              style: TextStyle(fontSize: 14, color: Colors.black38),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartaoFavorito(Receita receita) {
    final tempoTexto = receita.tempoTotalMinutos != null
        ? '${receita.tempoTotalMinutos} min'
        : 'Tempo não informado';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaginaDetalhes(
              receita: receita,
              favoritosEstado: widget.favoritosEstado,
            ),
          ),
        );
      },
      child: Container(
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
            ClipRRect(
              borderRadius: BorderRadius.zero,
              child: Image.network(
                receita.imagem,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 64,
                    height: 64,
                    color: Colors.grey[300],
                    child: const Icon(Icons.restaurant, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    receita.nome,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        tempoTexto,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {
                widget.favoritosEstado.removerFavorito(receita.id);
              },
              icon: const Icon(Icons.favorite, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
