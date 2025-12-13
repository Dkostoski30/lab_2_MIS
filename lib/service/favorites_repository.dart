import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/meal_summary.dart';

class FavoritesRepository {
  final _db = FirebaseFirestore.instance;

  Future<void> addFavorite(MealSummary meal) async {
    await _db.collection('favorites').doc(meal.id).set(meal.toMap());
  }

  Future<void> removeFavorite(String id) async {
    await _db.collection('favorites').doc(id).delete();
  }

  Stream<List<MealSummary>> getFavorites() {
    return _db.collection('favorites').snapshots().map(
          (snapshot) => snapshot.docs
          .map((doc) => MealSummary.fromMap(doc.data()))
          .toList(),
    );
  }
  Stream<bool> isFavorite(String id) {
    return _db
        .collection('favorites')
        .doc(id)
        .snapshots()
        .map((doc) => doc.exists);
  }
}
