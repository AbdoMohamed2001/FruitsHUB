import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// ONE-TIME seed: writes every product in `assets/seed/products.json` to
/// `products/<productId>` using merge, so:
/// - fields in the JSON replace the same fields in Firestore,
/// - fields that exist only in Firestore are kept,
/// - documents that don't exist yet are created.
///
/// Safe to run more than once. Remove the call from main.dart (and the asset)
/// after it has run successfully.
Future<void> seedProductsFromJson() async {
  final raw = await rootBundle.loadString('assets/seed/products.json');
  final products = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();

  final firestore = FirebaseFirestore.instance;
  final collection = firestore.collection('products');

  var batch = firestore.batch();
  var pending = 0;
  var written = 0;
  var skipped = 0;

  for (final product in products) {
    final productId = product['productId']?.toString() ?? '';
    if (productId.isEmpty) {
      skipped++;
      continue;
    }
    batch.set(collection.doc(productId), product, SetOptions(merge: true));
    written++;
    pending++;
    // Firestore batches are limited to 500 writes.
    if (pending == 400) {
      await batch.commit();
      batch = firestore.batch();
      pending = 0;
    }
  }

  if (pending > 0) await batch.commit();
  debugPrint('seedProductsFromJson: wrote $written products'
      '${skipped > 0 ? ', skipped $skipped without productId' : ''}');
}
