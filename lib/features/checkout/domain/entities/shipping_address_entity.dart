/// Delivery address entered on the Address step. Email is optional.
class ShippingAddressEntity {
  final String fullName;
  final String phone;
  final String email;
  final String address;
  final String city;
  final String details;

  const ShippingAddressEntity({
    required this.fullName,
    required this.phone,
    this.email = '',
    required this.address,
    required this.city,
    this.details = '',
  });

  /// One line for the review step and the saved order,
  /// e.g. "12 Jalan Ampang, Floor 3, Kuala Lumpur".
  String get oneLine =>
      [address, details, city].where((p) => p.trim().isNotEmpty).join(', ');

  /// What the order stores, so whoever delivers it can call the customer:
  /// "Ahmad Ali · +60 12-345 6789 — 12 Jalan Ampang, Kuala Lumpur".
  String get forOrder => '$fullName · $phone — $oneLine';

  factory ShippingAddressEntity.fromJson(Map<String, dynamic> json) =>
      ShippingAddressEntity(
        fullName: json['fullName']?.toString() ?? '',
        phone: json['phone']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        address: json['address']?.toString() ?? '',
        city: json['city']?.toString() ?? '',
        details: json['details']?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'phone': phone,
        'email': email,
        'address': address,
        'city': city,
        'details': details,
      };
}
