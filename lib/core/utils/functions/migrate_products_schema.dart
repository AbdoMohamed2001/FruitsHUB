import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

/// ONE-TIME migration of the `products` collection to the new schema.
///
/// - `name` / `description`: plain String -> map {en, ar, my} (the existing
///   text is copied into all three languages; edit translations later).
/// - Adds any missing new-schema field with a default value.
/// - Never overwrites a field that already exists, and keeps every old field.
///
/// Safe to run more than once. Remove the call from main.dart after it has
/// run successfully.
Future<void> migrateProductsSchema() async {
  final firestore = FirebaseFirestore.instance;
  final snapshot = await firestore.collection('products').get();

  var batch = firestore.batch();
  var pending = 0;
  var updatedDocs = 0;

  for (final doc in snapshot.docs) {
    final data = doc.data();
    final updates = <String, dynamic>{};

    for (final field in ['name', 'description']) {
      final value = data[field];
      if (value is! Map) {
        final text = value?.toString() ?? '';
        updates[field] = {'en': text, 'ar': text, 'my': text};
      }
    }

    final imageUrl = data['imageUrl'];
    final defaults = <String, dynamic>{
      'category': '',
      'colors': <String>[],
      'createdAt': DateTime.now().toUtc().toIso8601String(),
      'discount': 0,
      'discountedPrice': data['price'] ?? 0,
      'gender': '',
      'images':
          imageUrl is String && imageUrl.isNotEmpty ? [imageUrl] : <String>[],
      'inSale': data['inOffer'] ?? false,
      'inStock': true,
      'price': 0,
      'productId': data['docId'] ?? doc.id,
      'ratings': <num>[],
      'salesCount': 0,
      'sizes': <String>[],
    };
    defaults.forEach((key, value) {
      if (!data.containsKey(key)) updates[key] = value;
    });

    if (updates.isEmpty) continue;

    batch.update(doc.reference, updates);
    updatedDocs++;
    pending++;
    // Firestore batches are limited to 500 writes.
    if (pending == 450) {
      await batch.commit();
      batch = firestore.batch();
      pending = 0;
    }
  }

  if (pending > 0) await batch.commit();
  debugPrint(
      'migrateProductsSchema: updated $updatedDocs of ${snapshot.docs.length} products');
}
