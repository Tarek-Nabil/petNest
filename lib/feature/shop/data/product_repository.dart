import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pet_nest/core/theme/app_assets.dart';
import 'product_model.dart';

class ProductRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static final List<ProductModel> _fallbackProducts = [
    ProductModel(
      id: 'fallback_prod_1',
      image: AppAssets.food,
      title: 'Premium Dog Harness',
      price: '\$34.99',
      rating: 4.8,
      reviews: 124,
      category: 'Dogs',
    ),
    ProductModel(
      id: 'fallback_prod_2',
      image: AppAssets.catPost,
      title: 'Cat Scratching Post',
      price: '\$28.50',
      rating: 4.6,
      reviews: 89,
      category: 'Cats',
    ),
    ProductModel(
      id: 'fallback_prod_3',
      image: AppAssets.dog,
      title: 'Aquarium Filter Pro',
      price: '\$56.00',
      rating: 4.9,
      reviews: 212,
      category: 'Fish',
    ),
    ProductModel(
      id: 'fallback_prod_4',
      image: AppAssets.bird,
      title: 'Bird Cage Deluxe',
      price: '\$89.99',
      rating: 4.7,
      reviews: 57,
      category: 'Birds',
    ),
  ];

  Stream<List<ProductModel>> getProductsStream({String? category}) {
    Query query = _db.collection('products');

    if (category != null &&
        category.isNotEmpty &&
        category.toLowerCase() != 'all') {
      query = query.where('category', isEqualTo: category);
    }

    return _mapProductsStream(query.snapshots(), category: category);
  }

  Stream<List<ProductModel>> getPopularProductsStream({int limit = 2}) {
    return _mapProductsStream(
      _db.collection('products').limit(limit).snapshots(),
      limit: limit,
    );
  }

  Stream<List<ProductModel>> _mapProductsStream(
    Stream<QuerySnapshot> snapshots, {
    String? category,
    int? limit,
  }) {
    return snapshots
        .map((snapshot) {
          final products = snapshot.docs
              .map(
                (doc) => ProductModel.fromFirestore(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                ),
              )
              .toList();
          return products;
        })
        .handleError((Object error, StackTrace stackTrace) {
          return _fallbackProductsByCategory(category: category, limit: limit);
        });
  }

  List<ProductModel> _fallbackProductsByCategory({
    String? category,
    int? limit,
  }) {
    final filtered =
        category == null || category.isEmpty || category.toLowerCase() == 'all'
        ? _fallbackProducts
        : _fallbackProducts
              .where(
                (product) =>
                    product.category.toLowerCase() == category.toLowerCase(),
              )
              .toList();

    if (limit == null || limit <= 0) {
      return filtered;
    }

    return filtered.take(limit).toList();
  }
}
