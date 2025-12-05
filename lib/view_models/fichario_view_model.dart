import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/fichario.dart';

class FicharioViewModel extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Fichario> ficharios = [];
  bool loading = false;

  Future<void> fetchFicharios() async {
    loading = true;
    notifyListeners();

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final snapshot = await _firestore
        .collection('usuarios')
        .doc(user.uid)
        .collection('ficharios')
        .get();

    ficharios = snapshot.docs
        .map((doc) => Fichario.fromFirestore(doc.data(), doc.id))
        .toList();

    loading = false;
    notifyListeners();
  }

  Future<void> criarFichario(String nome, String imagem) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final docRef = _firestore
        .collection('usuarios')
        .doc(user.uid)
        .collection('ficharios')
        .doc(); 

    final fichario = Fichario(id: docRef.id, nome: nome, imagem: imagem);

    await docRef.set(fichario.toMap());
    await fetchFicharios();
  }

  Future<void> deletarFichario(String ficharioId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await _firestore
        .collection('usuarios')
        .doc(user.uid)
        .collection('ficharios')
        .doc(ficharioId)
        .delete();

    await fetchFicharios();
  }

// Oi professor, como você deve ter percebido no vídeo eu fiquei até meio confuso quando vi que não tinha um método pra alterar fichário...
// Na hora de desenvolver acabei esquecendo e tive que criar esse método depois de já ter gravado o vídeo, pelo menos agora o CRUD está mais completo.

  Future<void> alterarFichario(String ficharioId, String novoNome, String novaImagem) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await _firestore
        .collection('usuarios')
        .doc(user.uid)
        .collection('ficharios')
        .doc(ficharioId)
        .update({
          'nome': novoNome,
          'imagem': novaImagem,
        });

    await fetchFicharios();
  }
}
