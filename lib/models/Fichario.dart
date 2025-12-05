class Fichario {
  final String id;
  final String nome;
  final String imagem;

  Fichario({
    required this.id,
    required this.nome,
    required this.imagem,
  });

  factory Fichario.fromFirestore(Map<String, dynamic> data, String docId) {
    return Fichario(
      id: docId,
      nome: data['nome'],
      imagem: data['imagem'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'imagem': imagem,
    };
  }
}
