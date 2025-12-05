import 'package:cardllector/models/CartaNoFichario.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/Carta.dart';

class FicharioDetalheViewModel {
  final String ficharioId;

  FicharioDetalheViewModel(this.ficharioId);

  final _fire = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get uid => _auth.currentUser!.uid;


  Stream<List<Carta>> getCartasGlobais() {
    return _fire.collection('cartas').snapshots().map(
          (snap) => snap.docs
              .map((d) => Carta.fromFirestore(d.data()))
              .toList(),
        );
  }

  double _precoPorEstado(Carta carta, EstadoCarta estado) {
    switch (estado) {
      case EstadoCarta.NM:
        return carta.precoNM;
      case EstadoCarta.SP:
        return carta.precoSP;
      case EstadoCarta.D:
        return carta.precoD;
    }
  }


  Future<void> addCartaAoFichario(Carta carta, EstadoCarta estado) async {
    final preco = _precoPorEstado(carta, estado);

    final ref = _fire
        .collection('usuarios')
        .doc(uid)
        .collection('ficharios')
        .doc(ficharioId)
        .collection('cartas')
        .doc('${carta.nome}_${estado.name}');

    final doc = await ref.get();

    if (doc.exists) {
      await ref.update({
        'quantidade': FieldValue.increment(1),
      });
    } else {
      await ref.set({
        'nome': carta.nome,
        'imagem': carta.imagem,
        'estado': estado.name,
        'precoSelecionado': preco,
        'quantidade': 1,
      });
    }
  }


  Stream<List<CartaNoFichario>> getCartasDoFichario() {
    return _fire
        .collection('usuarios')
        .doc(uid)
        .collection('ficharios')
        .doc(ficharioId)
        .collection('cartas')
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((d) => CartaNoFichario.fromFirestore(d))
              .toList(),
        );
  }

  Future<void> removerQuantidade(String cartaId, int quantidadeAtual) async {
    final ref = _fire
        .collection('usuarios')
        .doc(uid)
        .collection('ficharios')
        .doc(ficharioId)
        .collection('cartas')
        .doc(cartaId);

    if (quantidadeAtual > 1) {
      await ref.update({
        'quantidade': FieldValue.increment(-1),
      });
    } else {
      await ref.delete();
    }
  }
}
