import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../generated/l10n.dart';
import '../checkout_text_field.dart';
import 'address_form_controllers.dart';
import 'save_address_switch.dart';

/// Step 2: name, phone, optional email, address, city and details.
class AddressStep extends StatelessWidget {
  const AddressStep({
    super.key,
    required this.formKey,
    required this.controllers,
    required this.saveAddress,
    required this.onSaveAddressChanged,
  });

  final GlobalKey<FormState> formKey;
  final AddressFormControllers controllers;
  final bool saveAddress;
  final ValueChanged<bool> onSaveAddressChanged;

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// 8–15 digits, optional leading "+" (spaces and dashes allowed).
  static bool _isValidPhone(String v) {
    final digits = v.replaceAll(RegExp(r'[\s-]'), '');
    return RegExp(r'^\+?\d{8,15}$').hasMatch(digits);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 16),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          CheckoutTextField(
            controller: controllers.fullName,
            hint: s.fullName,
            prefixIcon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 12),
          CheckoutTextField(
            controller: controllers.phone,
            hint: s.phoneNumber,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[\d+\s-]')),
            ],
            prefixIcon: Icons.phone_outlined,
            validator: (v) => _isValidPhone(v) ? null : s.invalidPhone,
          ),
          const SizedBox(height: 12),
          CheckoutTextField(
            controller: controllers.email,
            hint: s.emailOptional,
            isRequired: false,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.mail_outline_rounded,
            validator: (v) => _email.hasMatch(v) ? null : s.invalidEmail,
          ),
          const SizedBox(height: 12),
          CheckoutTextField(
            controller: controllers.address,
            hint: s.address,
            keyboardType: TextInputType.streetAddress,
            prefixIcon: Icons.location_on_outlined,
          ),
          const SizedBox(height: 12),
          CheckoutTextField(
            controller: controllers.city,
            hint: s.city,
            prefixIcon: Icons.location_city_outlined,
          ),
          const SizedBox(height: 12),
          CheckoutTextField(
            controller: controllers.details,
            hint: s.addressDetails,
            isRequired: false,
            textInputAction: TextInputAction.done,
            prefixIcon: Icons.apartment_outlined,
          ),
          const SizedBox(height: 8),
          SaveAddressSwitch(
            value: saveAddress,
            onChanged: onSaveAddressChanged,
          ),
        ],
      ),
    );
  }
}
