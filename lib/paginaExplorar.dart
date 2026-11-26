import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/favoritosEstado.dart';
import 'package:projetoflutteraula02/paginaDetalhes.dart';
import 'package:projetoflutteraula02/receita.dart';
import 'package:projetoflutteraula02/receita_api.dart';

class PaginaExplorar extends StatefulWidget {
  final FavoritosEstado favoritosEstado;

  const PaginaExplorar({super.key, required this.favoritosEstado});

  @override
  State<PaginaExplorar> createState() => _PaginaExplorarState();
}

class _PaginaExplorarState extends State<PaginaExplorar> {
  List<Receita> _receitas = [];
  bool _carregando = false;
  String? _erroCarregamento;
  String? _categoriaSelecionada;

  final List<Map<String, dynamic>> _categorias = const [
    {
      'titulo': 'Café da Manhã',
      'tipoApi': 'Breakfast',
      'imagem': 'assets/cafeManha.png',
    },
    {'titulo': 'Almoço', 'tipoApi': 'Lunch', 'imagem': 'assets/sopaLegume.png'},
    {'titulo': 'Jantar', 'tipoApi': 'Dinner', 'imagem': 'assets/pizza.png'},
    {'titulo': 'Lanches', 'tipoApi': 'Snack', 'icone': Icons.fastfood},
    {'titulo': 'Sobremesas', 'tipoApi': 'Dessert', 'icone': Icons.cake},
    {'titulo': 'Acompanhamentos', 'tipoApi': 'Side Dish', 'icone': Icons.eco},
  ];

  @override
  void initState() {
    super.initState();
    _carregarReceitas();
  }

  Future<void> _carregarReceitas() async {
    setState(() {
      _carregando = true;
      _erroCarregamento = null;
    });

    try {
      final receitas = await ReceitaApi.buscarReceitas();
      setState(() {
        _receitas = receitas;
        _carregando = false;
      });
    } catch (erro) {
      setState(() {
        _erroCarregamento = erro.toString();
        _carregando = false;
      });
    }
  }

  void _selecionarCategoria(String tipoApi) {
    setState(() {
      if (_categoriaSelecionada == tipoApi) {
        _categoriaSelecionada = null;
      } else {
        _categoriaSelecionada = tipoApi;
      }
    });
  }

  List<Receita> _obterReceitasExibidas() {
    if (_categoriaSelecionada != null) {
      return _receitas.where((receita) {
        return receita.tiposRefeicao.any(
          (tipo) => tipo.toLowerCase() == _categoriaSelecionada!.toLowerCase(),
        );
      }).toList();
    }

    final populares = List<Receita>.from(_receitas);
    populares.sort((a, b) => (b.avaliacao ?? 0).compareTo(a.avaliacao ?? 0));
    return populares.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    final receitasExibidas = _obterReceitasExibidas();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF3e8948),
        iconTheme: const IconThemeData(color: Colors.white),
        shape: const Border(
          bottom: BorderSide(color: Colors.black, width: 2.0),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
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
              children: _categorias.map((categoria) {
                return _cartaoCategoria(
                  categoria['titulo'] as String,
                  categoria['tipoApi'] as String,
                  icone: categoria['icone'] as IconData?,
                  imagem: categoria['imagem'] as String?,
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _categoriaSelecionada == null
                      ? 'Mais populares'
                      : 'Receitas filtradas',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (_categoriaSelecionada != null)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _categoriaSelecionada = null;
                      });
                    },
                    child: const Text(
                      'Ver populares',
                      style: TextStyle(color: Color(0xFF3e8948)),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (_carregando)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (_erroCarregamento != null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/Alerta.png',
                        width: 48,
                        height: 48,
                        filterQuality: FilterQuality.none,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _erroCarregamento!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _carregarReceitas,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Tentar Novamente'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF56E39F),
                          foregroundColor: const Color(0xFF1E352F),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                            side: BorderSide(color: Colors.black, width: 2.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (receitasExibidas.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Nenhuma receita encontrada nessa categoria.',
                    style: TextStyle(color: Colors.black54, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              ...receitasExibidas.map((receita) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _cartaoReceita(receita),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _cartaoCategoria(
    String nome,
    String tipoApi, {
    IconData? icone,
    String? imagem,
  }) {
    final selecionada = _categoriaSelecionada == tipoApi;

    return GestureDetector(
      onTap: () => _selecionarCategoria(tipoApi),
      child: Container(
        decoration: BoxDecoration(
          color: selecionada ? const Color(0xFF56E39F) : Colors.white,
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
            if (imagem != null)
              Image.asset(
                imagem,
                width: 48,
                height: 48,
                filterQuality: FilterQuality.none,
              )
            else if (icone != null)
              Icon(
                icone,
                size: 48,
                color: selecionada
                    ? const Color(0xFF1E352F)
                    : const Color(0xFF3e8948),
              ),
            const SizedBox(height: 8),
            Text(
              nome,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartaoReceita(Receita receita) {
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
                    child: Center(
                      child: Image.asset(
                        'assets/fallback.png',
                        width: 36,
                        height: 36,
                        filterQuality: FilterQuality.none,
                      ),
                    ),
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
                      Image.asset(
                        'assets/relogio.png',
                        width: 14,
                        height: 14,
                        filterQuality: FilterQuality.none,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        tempoTexto,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                      if (receita.avaliacao != null) ...[
                        const SizedBox(width: 12),
                        Image.asset(
                          'assets/estrela.png',
                          width: 14,
                          height: 14,
                          filterQuality: FilterQuality.none,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          receita.avaliacao!.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
