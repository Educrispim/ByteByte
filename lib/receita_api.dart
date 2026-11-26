import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:projetoflutteraula02/receita.dart';

class ReceitaApi {
  static Future<List<Receita>> buscarReceitas() async {
    final url = Uri.https('dummyjson.com', '/recipes');
    return _fazerRequisicaoLista(url);
  }

  static Future<List<Receita>> pesquisarReceitas(String termo) async {
    final url = Uri.https('dummyjson.com', '/recipes/search', {
      'q': termo.trim(),
    });
  return _fazerRequisicaoLista(url);
  }

  static Future<List<Receita>> _fazerRequisicaoLista(Uri url) async {
    try {
      final resposta = await http.get(url);

      if (resposta.statusCode != 200) {
              throw Exception('Erro no servidor (código ${resposta.statusCode}).');
      }

      final dados = jsonDecode(resposta.body);
      if (dados is! Map<String, dynamic> || dados['recipes'] is! List){
        throw Exception('Resposta da API em formato inesperado');
      }

      final listaJson = dados['recipes'] as List;
      final List<Receita> receitas = [];

      for(final item in listaJson) {
        if (item is Map<String, dynamic>) {
        receitas.add(Receita.fromJson(item));
      }
    }

    return receitas;
  } catch (erro) {
    if (erro is FormatException) {
      throw Exception('Não foi possível ler os dados recebidos.');
    }
    if (erro is Exception) {
    rethrow;
    }
    throw Exception('Falha de conexão. Verifique sua Internet.');
    }
  }
}