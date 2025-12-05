import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EdicaoViewModel extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Map<String, dynamic>> edicoes = [];
  List<Map<String, dynamic>> cartas = [];


  Future<void> fetchEdicoes() async {
    final snapshot = await _firestore.collection('edicoes').get();
    edicoes = snapshot.docs.map((doc) => doc.data()..['id'] = doc.id).toList();
    notifyListeners();
  }

 
  Future<void> fetchCartas(String edicaoId) async {
    final snapshot = await _firestore
        .collection('cartas')
        .where('edicaoId', isEqualTo: edicaoId)
        .get();
    cartas = snapshot.docs.map((doc) => doc.data()..['id'] = doc.id).toList();
    notifyListeners();
  }
}
