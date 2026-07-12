import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pet_nest/core/theme/app_assets.dart';

class FirebaseSeeder {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<bool> seedInitialData() async {
    try {
      await _seedPets();
      await _seedProducts();
      return true;
    } catch (e) {
      print('FirebaseSeeder Error: $e');
      return false;
    }
  }

  static Future<void> _seedPets() async {
    final QuerySnapshot snapshot = await _db.collection('pets').limit(1).get();
    if (snapshot.docs.isNotEmpty) return; // Already seeded

    final List<Map<String, dynamic>> initialPets = [
      {
        "id": "pet_1",
        "image": AppAssets.bella,
        "name": "Bella",
        "breed": "Golden Retriever",
        "age": "2 yrs",
        "price": "\$850",
        "badge": "Vaccinated",
        "rating": 4.9,
        "category": "Dogs",
      },
      {
        "id": "pet_2",
        "image": AppAssets.dog,
        "name": "Luna",
        "breed": "Persian Cat",
        "age": "1 yrs",
        "price": "\$420",
        "badge": "Friendly",
        "rating": 4.9,
        "category": "Cats",
      },
      {
        "id": "pet_3",
        "image": AppAssets.bird,
        "name": "Charlie",
        "breed": "Cockatiel",
        "age": "6 mos",
        "price": "\$150",
        "badge": "Playful",
        "rating": 4.7,
        "category": "Birds",
      },
      {
        "id": "pet_4",
        "image": AppAssets.royal,
        "name": "Bubbles",
        "breed": "Goldfish",
        "age": "3 mos",
        "price": "\$15",
        "badge": "Calm",
        "rating": 4.5,
        "category": "Fish",
      },
    ];

    for (var pet in initialPets) {
      await _db.collection('pets').doc(pet['id']).set(pet);
    }
    print("FirebaseSeeder: Pets collection successfully seeded.");
  }

  static Future<void> _seedProducts() async {
    print('DEBUG: _seedProducts started');
    final QuerySnapshot snapshot = await _db.collection('products').get();

    // Delete all existing products
    print('DEBUG: Deleting ${snapshot.docs.length} existing products');
    for (var doc in snapshot.docs) {
      await _db.collection('products').doc(doc.id).delete();
    }

    final List<Map<String, dynamic>> initialProducts = [
      {
        "id": "prod_1",
        "image": AppAssets.food,
        "title": "Premium Dog Harness",
        "price": "\$34.99",
        "rating": 4.8,
        "reviews": 124,
        "category": "Dogs",
      },
      {
        "id": "prod_2",
        "image": AppAssets.catPost,
        "title": "Cat Scratching Post",
        "price": "\$28.50",
        "rating": 4.6,
        "reviews": 89,
        "category": "Cats",
      },
      {
        "id": "prod_3",
        "image": AppAssets.dog,
        "title": "Aquarium Filter Pro",
        "price": "\$56.00",
        "rating": 4.9,
        "reviews": 212,
        "category": "Fish",
      },
      {
        "id": "prod_4",
        "image": AppAssets.bird,
        "title": "Bird Cage Deluxe",
        "price": "\$89.99",
        "rating": 4.7,
        "reviews": 57,
        "category": "Birds",
      },
      {
        "id": "prod_5",
        "image": AppAssets.royal,
        "title": "Royal Canin 4kg",
        "price": "\$42.99",
        "rating": 4.9,
        "reviews": 341,
        "category": "Cats",
      },
      {
        "id": "prod_6",
        "image": AppAssets.bella,
        "title": "Bella Dog Bed",
        "price": "\$39.99",
        "rating": 4.5,
        "reviews": 193,
        "category": "Dogs",
      },
    ];

    for (var product in initialProducts) {
      await _db.collection('products').doc(product['id']).set(product);
    }
    print(
      "FirebaseSeeder: Products collection successfully seeded with ${initialProducts.length} products.",
    );
  }
}
