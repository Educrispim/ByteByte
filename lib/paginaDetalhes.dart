import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/favoritosEstado.dart';
import 'package:projetoflutteraula02/receita.dart';

class PaginaDetalhes extends StatefulWidget {
  final Receita receita;
  final FavoritosEstado favoritosEstado;

  const PaginaDetalhes({
    super.key,
    required this.receita,
    required this.favoritosEstado,
  });
  @override
  State<PaginaDetalhes> createState() => _PaginaDetalhesState();
}

class _PaginaDetalhesState extends State<PaginaDetalhes> {
  @override
  void initState() {
    super.initState();
    // Ouve mudanças nos favoritos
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
    // Calcula o tempo total
    final tempoTexto = widget.receita.tempoTotalMinutos != null
        ? '${widget.receita.tempoTotalMinutos} min'
        : 'Tempo não informado';

    final isFavorito = widget.favoritosEstado.isFavorito(widget.receita.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.receita.nome,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF3e8948),
        iconTheme: const IconThemeData(color: Colors.white),
        shape: const Border(
          bottom: BorderSide(color: Colors.black, width: 2.0),
        ),
        actions: [
          IconButton(
            onPressed: () {
              widget.favoritosEstado.alternarFavorito(widget.receita);
            },
            icon: Image.asset(
              isFavorito ? 'assets/favoritos.png' : 'assets/favoritosVazio.png',
              width: 26,
              height: 26,
              filterQuality: FilterQuality.none,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Imagem da receita (topo)
            _construirImagemTopo(),

            // Informações principais
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nome da receita
                  Text(
                    widget.receita.nome,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E352F),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Cards com informações rápidas
                  _construirCardsInfo(tempoTexto),

                  const SizedBox(height: 24),

                  // Tipos de refeição
                  if (widget.receita.tiposRefeicao.isNotEmpty)
                    _construirSecaoTipos(),

                  const SizedBox(height: 24),

                  // Ingredientes
                  _construirSecaoIngredientes(),

                  const SizedBox(height: 24),

                  // Modo de preparo
                  _construirSecaoPreparo(),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirImagemTopo() {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black, width: 2.0)),
      ),
      child: widget.receita.imagem.isNotEmpty
          ? Image.network(
              widget.receita.imagem,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: Center(
                    child: Image.asset(
                      'assets/fallback.png',
                      width: 80,
                      height: 80,
                      filterQuality: FilterQuality.none,
                    ),
                  ),
                );
              },
            )
          : Container(
              color: Colors.grey[300],
              child: Center(
                child: Image.asset(
                  'assets/fallback.png',
                  width: 80,
                  height: 80,
                  filterQuality: FilterQuality.none,
                ),
              ),
            ),
    );
  }

  Widget _construirCardsInfo(String tempoTexto) {
    return Row(
      children: [
        // Tempo
        Expanded(
          child: _construirCardInfo('assets/relogio.png', 'Tempo', tempoTexto),
        ),
        const SizedBox(width: 12),

        // Porções
        Expanded(
          child: _construirCardInfo(
            'assets/Pessoas.png',
            'Porções',
            widget.receita.porcoes != null
                ? '${widget.receita.porcoes}'
                : 'N/D',
          ),
        ),
        const SizedBox(width: 12),

        // Avaliação
        Expanded(
          child: _construirCardInfo(
            'assets/estrela.png',
            'Avaliação',
            widget.receita.avaliacao != null
                ? widget.receita.avaliacao!.toStringAsFixed(1)
                : 'N/D',
          ),
        ),
      ],
    );
  }

  Widget _construirCardInfo(String caminhoImagem, String titulo, String valor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 2.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0xff1E352F),
            blurRadius: 0,
            offset: Offset(4, 4),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Image.asset(
            caminhoImagem,
            width: 28,
            height: 28,
            filterQuality: FilterQuality.none,
          ),
          const SizedBox(height: 4),
          Text(
            titulo,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 2),
          Text(
            valor,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _construirSecaoTipos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tipo de Refeição',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E352F),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.receita.tiposRefeicao.map((tipo) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF56E39F),
                border: Border.all(color: Colors.black, width: 2.0),
              ),
              child: Text(
                tipo,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E352F),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _construirSecaoIngredientes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ingredientes',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E352F),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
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
          child: widget.receita.ingredientes.isEmpty
              ? const Text(
                  'Nenhum ingrediente informado.',
                  style: TextStyle(color: Colors.black54),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widget.receita.ingredientes.asMap().entries.map((
                    entry,
                  ) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            size: 20,
                            color: Color(0xFF3e8948),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
        ),
      ],
    );
  }

  Widget _construirSecaoPreparo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Modo de Preparo',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E352F),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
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
          child: widget.receita.instrucoes.isEmpty
              ? const Text(
                  'Nenhuma instrução informada.',
                  style: TextStyle(color: Colors.black54),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widget.receita.instrucoes.asMap().entries.map((
                    entry,
                  ) {
                    final numero = entry.key + 1;
                    final instrucao = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3e8948),
                              border: Border.all(
                                color: Colors.black,
                                width: 2.0,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '$numero',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              instrucao,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
        ),
      ],
    );
  }
}
