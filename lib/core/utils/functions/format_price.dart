/// Formats a price in Malaysian Ringgit, e.g. `RM 319` or `RM 4.32`.
String formatPrice(num value) {
  final amount =
      value % 1 == 0 ? value.toInt().toString() : value.toStringAsFixed(2);
  return 'RM $amount';
}
