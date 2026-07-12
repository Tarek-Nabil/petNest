class ProductModel {
  final String id;
  final String image;
  final String title;
  final String price;
  final double rating;
  final int reviews;
  final String category;

  ProductModel({
    required this.id,
    required this.image,
    required this.title,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.category,
  });

  factory ProductModel.fromFirestore(Map<String, dynamic> data, String documentId) {
    return ProductModel(
      id: documentId,
      image: data['image'] ?? '',
      title: data['title'] ?? '',
      price: data['price'] ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      reviews: (data['reviews'] as num?)?.toInt() ?? 0,
      category: data['category'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'image': image,
      'title': title,
      'price': price,
      'rating': rating,
      'reviews': reviews,
      'category': category,
    };
  }
}
