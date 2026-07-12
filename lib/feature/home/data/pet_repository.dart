import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pet_nest/core/theme/app_assets.dart';
import 'pet_model.dart';

class PetRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  static final List<PetModel> _fallbackPets = [
    PetModel(
      id: 'fallback_pet_1',
      image: AppAssets.bella,
      name: 'Bella',
      breed: 'Golden Retriever',
      age: '2 yrs',
      price: '\$850',
      badge: 'Vaccinated',
      rating: 4.9,
      category: 'Dogs',
    ),
    PetModel(
      id: 'fallback_pet_2',
      image: AppAssets.dog,
      name: 'Luna',
      breed: 'Persian Cat',
      age: '1 yrs',
      price: '\$420',
      badge: 'Friendly',
      rating: 4.9,
      category: 'Cats',
    ),
    PetModel(
      id: 'fallback_pet_3',
      image: AppAssets.bird,
      name: 'Charlie',
      breed: 'Cockatiel',
      age: '6 mos',
      price: '\$150',
      badge: 'Playful',
      rating: 4.7,
      category: 'Birds',
    ),
    PetModel(
      id: 'fallback_pet_4',
      image: AppAssets.royal,
      name: 'Bubbles',
      breed: 'Goldfish',
      age: '3 mos',
      price: '\$15',
      badge: 'Calm',
      rating: 4.5,
      category: 'Fish',
    ),
  ];

  Stream<List<PetModel>> getPetsStream({String? category}) {
    Query query = _db.collection('pets');

    if (category != null && category.toLowerCase() != 'all') {
      query = query.where('category', isEqualTo: category);
    }

    return query
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map(
                (doc) => PetModel.fromFirestore(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                ),
              )
              .toList();
        })
        .handleError((Object error, StackTrace stackTrace) {
          return _fallbackPetsByCategory(category);
        });
  }

  List<PetModel> _fallbackPetsByCategory(String? category) {
    if (category == null ||
        category.isEmpty ||
        category.toLowerCase() == 'all') {
      return _fallbackPets;
    }

    return _fallbackPets
        .where((pet) => pet.category.toLowerCase() == category.toLowerCase())
        .toList();
  }
}
