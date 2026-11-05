import 'package:flutter/material.dart';

class PaginaInicial extends StatefulWidget {
  const PaginaInicial({super.key});

  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial> {
  final TextEditingController _controller = TextEditingController();
  String? _mensagemErro;
  String? _termoPesquisado;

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
  Widget _cartaoReceita(String nome,
      String caminhoIcone,
      String descricao,
      String tempoEstimado,) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ícone pixel art + nome da receita
          Row(
            children: [
              _imagemPixelArt(caminhoIcone, 32),
              const SizedBox(width: 10),
              Text(
                nome,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Espaço reservado para imagem da receita(futuramente tenho que adicionar kkkk)
          Container(
            height: 140,
            width: double.infinity,
            color: Colors.grey[300],
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.image, size: 48, color: Colors.grey),
                SizedBox(height: 4),
                Text('Imagem da receita', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Breve descrição da receita
          Text(
            descricao,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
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
        // Campo de texto para digitar a busca
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            prefixIcon: Padding(
              padding: const EdgeInsets.all(10),
              child: _imagemPixelArt('assets/lupa.png', 40),
            ),
            hintText: 'Buscar receitas...',
            // Exibe a mensagem de erro abaixo do campo quando inválido
            errorText: _mensagemErro,
            errorMaxLines: 3,
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Color(0xFF3e8948),),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Botão de buscar — só inicia pesquisa se a entrada for válida
        ElevatedButton(
          onPressed: _realizarBusca,
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF3e8948),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: const Text(
            'Buscar',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        // Feedback do termo pesquisado — exibido após busca válida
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
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Explorar
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _imagemPixelArt('assets/compass.png', 40),
              const SizedBox(height: 4),
              const Text('Explorar', style: TextStyle(fontSize: 12)),
            ],
          ),
          // Favoritos
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _imagemPixelArt('assets/favoritos.png', 70),
              const SizedBox(height: 4),
              const Text('Favoritos', style: TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext contexto) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Byte a Byte', style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xFF3e8948),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Bem-vindo ao seu Mundo Digital de Receitas!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              // Barra de pesquisa e botão
              _barraDeBusca(contexto),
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
              ),              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _barraInferior(),
    );
  }
}



