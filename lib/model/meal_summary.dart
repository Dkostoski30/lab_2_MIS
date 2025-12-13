class MealSummary {
  final String id;
  final String name;
  final String thumb;

  MealSummary({
    required this.id,
    required this.name,
    required this.thumb,
  });

  // From API JSON
  factory MealSummary.fromJson(Map<String, dynamic> j) {
    return MealSummary(
      id: j['idMeal'] as String,
      name: j['strMeal'] as String,
      thumb: j['strMealThumb'] as String,
    );
  }

  // From Firestore Map
  factory MealSummary.fromMap(Map<String, dynamic> map) {
    return MealSummary(
      id: map['id'] as String,
      name: map['name'] as String,
      thumb: map['thumb'] as String,
    );
  }

  // To Firestore Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'thumb': thumb,
    };
  }
}
