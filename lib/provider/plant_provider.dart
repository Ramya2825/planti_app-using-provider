import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:planti_app/models/plant_model.dart';

class PlantProvider extends ChangeNotifier {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  List<Plant> plants = [];
  bool isLoading = false;
  String? errorMessage;

  List<Plant> get plant => plants;
  bool get isLoadings => isLoading;
  String? get errorMessages => errorMessage;

  Future<void> fetchPlants() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final QuerySnapshot snapshot = await firestore.collection('plants').get();
      plants = snapshot.docs.map((doc) {
        return Plant.fromFirestore(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      errorMessage = 'failed to load plants:$e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
