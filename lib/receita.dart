class Receita {
  final int id;
  final String nome;
  final List<String> ingredientes;
  final List<String> instrucoes;
  final String imagem;
  final int? tempoPreparo;
  final int? tempoCozimento;
  final int? porcoes;
  final double? avaliacao;
  final List<String> tiposRefeicao;

  Receita({
    required this.id,
    required this.nome,
    required this.ingredientes,
    required this.instrucoes,
    required this.imagem,
    this.tempoPreparo,
    this.tempoCozimento,
    this.porcoes,
    this.avaliacao,
    required this.tiposRefeicao,
  });

  int? get tempoTotalMinutos {
    if (tempoPreparo == null && tempoCozimento == null) {
      return null;
    }
    return (tempoPreparo ?? 0) + (tempoCozimento ?? 0);
  }

  factory Receita.fromJson(Map<String, dynamic> json){
    List<String> lerLista(dynamic valor){
      if (valor is List){
        return valor
            .map((item) => item.toString().trim())
            .where((texto) => texto.isNotEmpty)
            .toList();
      }
      return [];
    }

    int? lerInteiro(dynamic valor){
      if (valor is num) {
        return valor.toInt();
      }
      return null;
    }

    final nomeBruto = json['name']?.toString().trim() ?? '';

    return Receita(
      id: json['id'] as int,
      nome: nomeBruto.isNotEmpty ? nomeBruto : 'Receita sem nome',
      ingredientes: lerLista(json['ingredients']),
      instrucoes: lerLista(json['instructions']),
      imagem: json['image']?.toString().trim() ?? '',
      porcoes: lerInteiro(json['servings']),
      avaliacao: (json['rating'] as num?)?.toDouble(),
      tiposRefeicao: lerLista(json['mealType']),
      tempoCozimento: lerInteiro(json['cookTimeMinutes']),
      tempoPreparo: lerInteiro(json['prepTimeMinutes']),
    );
  }

}