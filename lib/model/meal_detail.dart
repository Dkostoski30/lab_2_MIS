class MealDetail {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumb;
  final String youtube;
  final Map<String, String> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumb,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> j) {
    Map<String, String> ingr = {};
    for (int i = 1; i <= 20; i++) {
      final ingKey = 'strIngredient$i';
      final measKey = 'strMeasure$i';
      final ing = (j[ingKey] ?? '')?.toString().trim();
      final meas = (j[measKey] ?? '')?.toString().trim();
      if (ing != null && ing.isNotEmpty) {
        if (meas != null && meas.isNotEmpty) {
          ingr[ing] = meas;
        } else {
          ingr[ing] = '';
        }
      }
    }

    return MealDetail(
      id: j['idMeal'] as String,
      name: j['strMeal'] as String? ?? '',
      category: j['strCategory'] as String? ?? '',
      area: j['strArea'] as String? ?? '',
      instructions: j['strInstructions'] as String? ?? '',
      thumb: j['strMealThumb'] as String? ?? '',
      youtube: j['strYoutube'] as String? ?? '',
      ingredients: ingr,
    );
  }
}
