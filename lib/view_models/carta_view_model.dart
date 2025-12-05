import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/carta.dart';

class CartaViewModel extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Carta? carta;
  bool loading = false;

  Future<void> carregarCarta(String id) async {
    loading = true;
    notifyListeners();

    final doc = await _db.collection("cartas").doc(id).get();

    if (doc.exists) {
      carta = Carta.fromFirestore(doc.data()!);
    } else {
      carta = null;
    }

    loading = false;
    notifyListeners();
  }
}
