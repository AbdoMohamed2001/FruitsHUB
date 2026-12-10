import 'package:flutter/material.dart';

import '../../../domain/entities/shipping_address_entity.dart';

/// Text controllers of the Address step, pre-filled from a saved address.
class AddressFormControllers {
  AddressFormControllers([ShippingAddressEntity? saved])
      : fullName = TextEditingController(text: saved?.fullName),
        phone = TextEditingController(text: saved?.phone),
        email = TextEditingController(text: saved?.email),
        address = TextEditingController(text: saved?.address),
        city = TextEditingController(text: saved?.city),
        details = TextEditingController(text: saved?.details);

  final TextEditingController fullName;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController address;
  final TextEditingController city;
  final TextEditingController details;

  ShippingAddressEntity toEntity() => ShippingAddressEntity(
        fullName: fullName.text.trim(),
        phone: phone.text.trim(),
        email: email.text.trim(),
        address: address.text.trim(),
        city: city.text.trim(),
        details: details.text.trim(),
      );

  void dispose() {
    for (final c in [fullName, phone, email, address, city, details]) {
      c.dispose();
    }
  }
}
