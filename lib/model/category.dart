class CategoryModel {
  final String id;
  final String name;
  final String thumb;
  final String description;

  CategoryModel({
    required this.id,
    required this.name,
    required this.thumb,
    required this.description,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> j) {
    return CategoryModel(
      id: j['idCategory'] as String,
      name: j['strCategory'] as String,
      thumb: j['strCategoryThumb'] as String,
      description: j['strCategoryDescription'] as String,
    );
  }
}
