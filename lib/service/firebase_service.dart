import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/meal_summary.dart';
import '../firebase_options.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Initialize Firebase
  static Future<void> init() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  /// Add favorite meal
  Future<void> addFavorite(MealSummary meal) async {
    await _db.collection('favorites').doc(meal.id).set(meal.toMap());
  }

  /// Remove favorite meal
  Future<void> removeFavorite(String id) async {
    await _db.collection('favorites').doc(id).delete();
  }

  /// Stream all favorites
  Stream<List<MealSummary>> getFavorites() {
    return _db.collection('favorites').snapshots().map(
          (snapshot) => snapshot.docs
          .map((doc) => MealSummary.fromMap(doc.data()))
          .toList(),
    );
  }
}
