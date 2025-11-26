class Category {
  final String id;
  final String name;
  final String thumbnail;
  final String description;

  Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  factory Category.fromJson(Map<String, dynamic> jsonData) {
    return Category(
      id: jsonData['idCategory'],
      name: jsonData['strCategory'],
      thumbnail: jsonData['strCategoryThumb'],
      description: jsonData['strCategoryDescription'],
    );
  }
}