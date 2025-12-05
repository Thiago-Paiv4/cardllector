class Carta {
  final String nome;
  final String imagem;
  final double precoNM;
  final double precoSP;
  final double precoD;

  Carta({
    required this.nome,
    required this.imagem,
    required this.precoNM,
    required this.precoSP,
    required this.precoD,
  });

  factory Carta.fromFirestore(Map<String, dynamic> data) {
    return Carta(
      nome: data['nome'],
      imagem: data['imagem'],
      precoNM: (data['precoNM'] as num).toDouble(),
      precoSP: (data['precoSP'] as num).toDouble(),
      precoD: (data['precoD'] as num).toDouble(),
    );
  }
}
