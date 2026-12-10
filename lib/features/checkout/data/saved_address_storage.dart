import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/services/shared_prefs_services.dart';
import '../domain/entities/shipping_address_entity.dart';

/// Keeps the user's address on this phone (per account) when "Save address"
/// is on, so the Address step is pre-filled next time.
abstract class SavedAddressStorage {
  static String get _key =>
      'saved_address_${FirebaseAuth.instance.currentUser?.uid ?? 'guest'}';

  static ShippingAddressEntity? read() {
    final raw = Prefs.getString(_key);
    if (raw == null || raw.isEmpty) return null;
    try {
      return ShippingAddressEntity.fromJson(
          jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(ShippingAddressEntity address) =>
      Prefs.setString(_key, jsonEncode(address.toJson()));

  static Future<void> clear() => Prefs.setString(_key, '');
}
