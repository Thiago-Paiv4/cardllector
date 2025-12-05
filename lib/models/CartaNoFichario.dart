import 'package:cloud_firestore/cloud_firestore.dart';

enum EstadoCarta { NM, SP, D }

class CartaNoFichario {
  final String id;             
  final String nome;
  final String imagem;
  final EstadoCarta estado;
  final double precoSelecionado;
  final int quantidade;

  CartaNoFichario({
    required this.id,
    required this.nome,
    required this.imagem,
    required this.estado,
    required this.precoSelecionado,
    required this.quantidade,
  });

 
  double get preco => precoSelecionado;

 
  factory CartaNoFichario.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    
    final estadoStr = (data['estado'] as String?) ?? 'NM';
    final quantidade = (data['quantidade'] as num?)?.toInt() ?? 1;
    final preco = (data['precoSelecionado'] as num?)?.toDouble() ?? 0.0;


    final estado = EstadoCarta.values.firstWhere(
      (e) => e.name == estadoStr,
      orElse: () => EstadoCarta.NM,
    );
    return CartaNoFichario(
      id: doc.id,
      nome: (data['nome'] as String?) ?? '',
      imagem: (data['imagem'] as String?) ?? '',
      estado: estado,
      precoSelecionado: preco,
      quantidade: quantidade,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'imagem': imagem,
      'estado': estado.name,
      'precoSelecionado': precoSelecionado,
      'quantidade': quantidade,
    };
  }
}
