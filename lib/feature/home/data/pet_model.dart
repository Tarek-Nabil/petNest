class PetModel {
  final String id;
  final String image;
  final String name;
  final String breed;
  final String age;
  final String price;
  final String badge;
  final double rating;
  final String category;

  PetModel({
    required this.id,
    required this.image,
    required this.name,
    required this.breed,
    required this.age,
    required this.price,
    required this.badge,
    required this.rating,
    required this.category,
  });

  factory PetModel.fromFirestore(Map<String, dynamic> data, String documentId) {
    return PetModel(
      id: documentId,
      image: data['image'] ?? '',
      name: data['name'] ?? '',
      breed: data['breed'] ?? '',
      age: data['age'] ?? '',
      price: data['price'] ?? '',
      badge: data['badge'] ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      category: data['category'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'image': image,
      'name': name,
      'breed': breed,
      'age': age,
      'price': price,
      'badge': badge,
      'rating': rating,
      'category': category,
    };
  }
}
