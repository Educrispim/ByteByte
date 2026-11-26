import 'package:flutter/material.dart';
import 'package:projetoflutteraula02/favoritosEstado.dart';
import 'package:projetoflutteraula02/paginaExplorar.dart';
import 'package:projetoflutteraula02/paginaFavoritos.dart';
import 'package:projetoflutteraula02/receita.dart';
import 'package:projetoflutteraula02/receita_api.dart';
import 'package:projetoflutteraula02/paginaDetalhes.dart';

class PaginaInicial extends StatefulWidget {
  final FavoritosEstado favoritosEstado;
  const PaginaInicial({super.key, required this.favoritosEstado});

  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial> {
  final TextEditingController _controller = TextEditingController();
  String? _mensagemErro;
  String? _termoPesquisado;
  List<Receita> _receitas = [];
  bool _carregando = false;
  String? _erroCarregamento;

  @override
  void initState() {
    super.initState();
    _carregarReceitas();

    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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

  void _tentarNovamente() {
    _carregarReceitas();
  }

  Future<void> _pesquisarReceitas(String termo) async {
    setState(() {
      _carregando = true;
      _erroCarregamento = null;
    });
    try {
      final receitas = await ReceitaApi.pesquisarReceitas(termo);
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

  void _limparPesquisa() {
    _controller.clear();
    setState(() {
      _mensagemErro = null;
      _termoPesquisado = null;
    });
    _carregarReceitas();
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
  Widget _cartaoReceita(Receita receita) {
    final tempoTexto = receita.tempoTotalMinutos != null
        ? '${receita.tempoTotalMinutos} min'
        : 'Tempo não informado';

    final descricao = receita.tiposRefeicao.isNotEmpty
        ? receita.tiposRefeicao.join(', ')
        : 'Receita deliciosa';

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
                ClipRRect(
                  borderRadius: BorderRadius.zero,
                  child: Image.network(
                    receita.imagem,
                    height: 72,
                    width: 72,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 72,
                        width: 72,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.restaurant,
                          size: 26,
                          color: Colors.grey,
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 72,
                        width: 72,
                        color: Colors.grey[300],
                        child: const Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nome da receita
                      Text(
                        receita.nome,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow:
                            TextOverflow.ellipsis, // Corta nomes muito longos
                      ),
                      const SizedBox(height: 6),
                      // Tipos de refeição
                      Text(
                        descricao,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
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
                  'Tempo estimado: $tempoTexto',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ],
        ),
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
    if (_carregando) return;

    final erro = _validar(_controller.text);
    setState(() {
      _mensagemErro = erro;
    });

    // Se a validação passou, executa a pesquisa
    if (erro == null) {
      final termo = _controller.text.trim();
      _pesquisarReceitas(termo);
      setState(() {
        _termoPesquisado = termo;
      });
    }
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
                    onSubmitted: (_) => _realizarBusca(),
                    decoration: InputDecoration(
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10),
                        child: _imagemPixelArt('assets/lupa.png', 24),
                      ),
                      suffixIcon: _controller.text.isNotEmpty
                          ? IconButton(
                              onPressed: _limparPesquisa,
                              icon: const Icon(Icons.clear, size: 20),
                              padding: EdgeInsets.zero,
                            )
                          : null,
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
                          color: _mensagemErro != null
                              ? Colors.red
                              : Colors.black,
                          width: 2.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: BorderSide(
                          color: _mensagemErro != null
                              ? Colors.red
                              : Colors.black,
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
                  onPressed: _carregando ? null : _realizarBusca,
                  style: ElevatedButton.styleFrom(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    minimumSize: Size.zero,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    side: const BorderSide(color: Colors.black, width: 2.0),
                    backgroundColor: _carregando
                        ? Colors.grey
                        : const Color(0xFF56E39F),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                  child: _carregando
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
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
        TextButton.icon(
          onPressed: _limparPesquisa,
          icon: const Icon(Icons.close, size: 16),
          label: const Text('Limpar'),
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF3e8948),
            padding: const EdgeInsets.symmetric(horizontal: 8),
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
                MaterialPageRoute(
                  builder: (_) =>
                      PaginaExplorar(favoritosEstado: widget.favoritosEstado),
                ),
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
                MaterialPageRoute(
                  builder: (_) =>
                      PaginaFavoritos(favoritosEstado: widget.favoritosEstado),
                ),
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
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0XFF1E352F),
              ),
            ),
            const SizedBox(height: 24),
            // Barra de pesquisa e botão
            _barraDeBusca(context),
            const SizedBox(height: 24),
            // Lista de receitas
            if (_carregando)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (_erroCarregamento != null)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Erro ao carregar receitas',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _erroCarregamento!,
                        style: const TextStyle(color: Colors.black54),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: _tentarNovamente,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Tentar Novamente'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF56E39F),
                          foregroundColor: const Color(0xFF1E352F),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                            side: BorderSide(color: Colors.black, width: 2.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (_receitas.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.search_off, size: 64, color: Colors.black38),
                      SizedBox(height: 16),
                      Text(
                        'Nenhuma receita encontrada.',
                        style: TextStyle(fontSize: 18, color: Colors.black54),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Tente buscar por outro termo.',
                        style: TextStyle(fontSize: 14, color: Colors.black38),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              ..._receitas.map((receita) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _cartaoReceita(receita),
                );
              }),
          ],
        ),
      ),
      bottomNavigationBar: _barraInferior(),
    );
  }
}
