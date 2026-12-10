import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/utils/backend_endpoints.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repos/categories_repo.dart';
import '../categories/default_categories.dart';
import '../models/category_model.dart';

class CategoriesRepoImpl implements CategoriesRepo {
  CategoriesRepoImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  /// Categories rarely change, so one read per app session is enough.
  List<CategoryEntity>? _cache;

  CollectionReference<Map<String, dynamic>> get _ref =>
      _firestore.collection(BackEndEndPoints.categoriesCollection);

  @override
  Future<List<CategoryEntity>> getCategories() async {
    if (_cache != null) return _cache!;
    try {
      // Sorted and filtered on the device: no Firestore index needed.
      final snapshot = await _ref.get();
      final categories = snapshot.docs
          .map((doc) => CategoryModel.fromJson(doc.id, doc.data()))
          .where((model) => model.isActive)
          .map((model) => model.toEntity())
          .toList()
        ..sort((a, b) => a.order.compareTo(b.order));
      if (categories.isEmpty) return kDefaultCategories;
      return _cache = categories;
    } catch (e) {
      log('error in getCategories in categories repo impl $e');
      return kDefaultCategories;
    }
  }
}
