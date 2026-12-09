import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// ONE-TIME sync of Shopee top sales (`assets/seed/shopee_top_sales.json`)
/// into `products`. Each entry: `{name, sold, price?, discountedPrice?,
/// image?, category?}`.
/// - Matching product (same productId slug or same name in any language):
///   only `salesCount` is updated to the Shopee sold number.
/// - No match: a new product is created with the Shopee data.
/// - Products not in the list get a random preview count (1–40).
///
/// Safe to run more than once (it sets the count, it doesn't add to it).
/// Returns false when the JSON is still empty (nothing to sync yet).
Future<bool> syncShopeeTopSales() async {
  final raw = await rootBundle.loadString('assets/seed/shopee_top_sales.json');
  final items = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  if (items.isEmpty) return false;

  final firestore = FirebaseFirestore.instance;
  final collection = firestore.collection('products');
  final existing = await collection.get();

  // Index existing docs by id and by every normalized name.
  final byKey = <String, DocumentReference>{};
  for (final doc in existing.docs) {
    byKey[doc.id] = doc.reference;
    final name = doc.data()['name'];
    final names = name is Map ? name.values : [name];
    for (final n in names) {
      if (n is String && n.trim().isNotEmpty) {
        byKey[_normalize(n)] = doc.reference;
      }
    }
  }

  final batch = firestore.batch();
  final touched = <String>{};
  var updated = 0;
  var created = 0;
  for (final item in items) {
    final name = item['name']?.toString().trim() ?? '';
    final sold = (item['sold'] as num?) ?? 0;
    if (name.isEmpty) continue;
    final slug = _slug(name);
    final productId = item['productId']?.toString();
    final ref = (productId != null ? byKey[productId] : null) ??
        byKey[slug] ??
        byKey[_normalize(name)];

    if (ref != null) {
      batch.update(ref, {'salesCount': sold});
      touched.add(ref.id);
      updated++;
      continue;
    }

    final price = (item['price'] as num?) ?? 0;
    final discounted = (item['discountedPrice'] as num?) ?? 0;
    final image = item['image']?.toString();
    batch.set(collection.doc(slug), {
      'productId': slug,
      'name': {'en': name, 'ar': name, 'my': name},
      'description': {'en': '', 'ar': '', 'my': ''},
      'category': item['category']?.toString() ?? '',
      'brand': 'Mawlana',
      'price': price,
      'discountedPrice': discounted,
      'discount': discounted > 0 && discounted < price
          ? ((price - discounted) / price * 100).round()
          : 0,
      'inSale': discounted > 0 && discounted < price,
      'inStock': true,
      'images': [if (image != null && image.isNotEmpty) image],
      'colors': <String>[],
      'sizes': <String>[],
      'ratings': <num>[],
      'salesCount': sold,
      'createdAt': DateTime.now().toIso8601String(),
    });
    touched.add(slug);
    created++;
  }

  // Preview data: random counts for every product not in the Shopee list.
  final random = Random();
  var randomized = 0;
  for (final doc in existing.docs) {
    if (touched.contains(doc.id)) continue;
    batch.update(doc.reference, {'salesCount': 1 + random.nextInt(40)});
    randomized++;
  }

  await batch.commit();
  debugPrint('syncShopeeTopSales: updated $updated, created $created, '
      'random $randomized');
  return true;
}

String _normalize(String s) =>
    s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9؀-ۿ]+'), ' ').trim();

String _slug(String s) => _normalize(s).replaceAll(' ', '-');
