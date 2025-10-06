class ProductModel {
  final String title;
  final String description;
  final double price;
  final String image;
  final String category;
  final dynamic id;
  final RatingModel rating;

  ProductModel({
    required this.category,
    required this.rating,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.id,
  });

  factory ProductModel.fromJson(Map<String, dynamic> jsonData) {
    return ProductModel(
      category: jsonData['category'] ?? '',
      title: jsonData['title'] ?? '',
      description: jsonData['description'] ?? '',
      price: (jsonData['price'] as num?)?.toDouble() ?? 0.0,
      image: jsonData['image'] ?? '',
      id: jsonData['id'],
      rating: RatingModel.fromJson(jsonData['rating'] ?? {}),
    );
  }
}

class RatingModel {
  final double rate;
  final int count;

  RatingModel({required this.rate, required this.count});

  factory RatingModel.fromJson(Map<String, dynamic> jsonData) {
    return RatingModel(
      rate: (jsonData['rate'] as num?)?.toDouble() ?? 0.0,
      count: (jsonData['count'] as int?) ?? 0,
    );
  }
}
