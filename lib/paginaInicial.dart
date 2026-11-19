import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/paginaExplorar.dart';
import 'package:projetoflutteraula02/paginaFavoritos.dart';

class PaginaInicial extends StatefulWidget {
  const PaginaInicial({super.key});

  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial> {
  final TextEditingController _controller = TextEditingController();
  String? _mensagemErro;
  String? _termoPesquisado;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Como se fosse um construtor pra as imagens em pixelart
  Widget _imagemPixelArt(String caminho, double tamanho) {
    return Image.asset(
      caminho,
      width: tamanho,
      height: tamanho,
      filterQuality: FilterQuality.none,
    );
  }

  // Card de receita com imagem, descrição e tempo estimado
  Widget _cartaoReceita(
      String nome,
      String caminhoIcone,
      String descricao,
      String tempoEstimado,
      ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Espaço reservado para imagem da receita
              Container(
                height: 72,
                width: 72,
                color: Colors.grey[300],
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image, size: 48, color: Colors.grey),
                    SizedBox(height: 4),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ícone e nome da receita
                    Row(
                      children: [
                        _imagemPixelArt(caminhoIcone, 25),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            nome,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Breve descrição da receita
                    Text(
                      descricao,
                      style: const TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Tempo estimado no canto inferior direito
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(Icons.access_time, size: 16, color: Colors.black54),
              const SizedBox(width: 4),
              Text(
                'Tempo estimado: $tempoEstimado',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String? _validar(String valor) {
    final trimado = valor.trim();
    if (trimado.isEmpty) {
      return 'Digite algo para pesquisar.\nNão é permitido enviar uma consulta vazia.';
    }
    if (trimado.length < 3) {
      return 'Digite pelo menos 3 caracteres para pesquisar.\nExemplo: "bolo", "pizza".';
    }
    return null;
  }

  void _realizarBusca() {
    final erro = _validar(_controller.text);
    setState(() {
      _mensagemErro = erro;
      if (erro == null) {
        _termoPesquisado = _controller.text.trim();
      }
    });
  }

  Widget _barraDeBusca(BuildContext contexto) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xff1E352F),
                        blurRadius: 0,
                        offset: Offset(6, 5),
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _controller,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10),
                        child: _imagemPixelArt('assets/lupa.png', 24),
                      ),
                      hintText: 'Buscar receitas...',
                      filled: true,
                      fillColor: Colors.grey[200],
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: BorderSide(color: Colors.black, width: 2.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: BorderSide(
                          color: _mensagemErro != null ? Colors.red : Colors.black,
                          width: 2.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: BorderSide(
                          color: _mensagemErro != null ? Colors.red : Colors.black,
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              DecoratedBox(
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xff1E352F),
                      blurRadius: 0,
                      offset: Offset(6, 5),
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _realizarBusca,
                  style: ElevatedButton.styleFrom(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    minimumSize: Size.zero,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    side: const BorderSide(color: Colors.black, width: 2.0),
                    backgroundColor: const Color(0xFF56E39F),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                  child: const Text(
                    'Buscar',
                    style: TextStyle(
                      color: Color(0xFF1E352F),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        if (_mensagemErro != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              _mensagemErro!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),

        if (_termoPesquisado != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              'Mostrando resultados para: "$_termoPesquisado"',
              style: const TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.black54,
              ),
            ),
          ),
      ],
    );
  }

  // Barra inferior com duas seções: Explorar e Favoritos
  Widget _barraInferior() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.black, width: 2.0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Explorar
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PaginaExplorar()),
              );
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _imagemPixelArt('assets/compass.png', 40),
                const SizedBox(height: 4),
                const Text('Explorar', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),

          // Favoritos
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PaginaFavoritos()),
              );
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _imagemPixelArt('assets/favoritos.png', 40),
                const SizedBox(height: 4),
                const Text('Favoritos', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ByteByte',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF3e8948),
        shape: const Border(
          bottom: BorderSide(color: Colors.black, width: 2.0),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Bem-vindo ao seu Mundo Digital de Receitas!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0XFF1E352F)),
            ),
            const SizedBox(height: 24),
            // Barra de pesquisa e botão
            _barraDeBusca(context),
            const SizedBox(height: 24),
            // Lista de receitas
            _cartaoReceita(
              'Pizza Margherita',
              'assets/pizza.png',
              'Pizza tradicional com molho de tomate, mozzarella fresca e folhas de manjericão.',
              '30 min',
            ),
            const SizedBox(height: 16),
            _cartaoReceita(
              'Sopa de Legumes',
              'assets/sopaLegume.png',
              'Sopa nutritiva com cenoura, batata, abóbora e temperos frescos da horta.',
              '45 min',
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      bottomNavigationBar: _barraInferior(),
    );
  }
}