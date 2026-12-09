import '../../../../generated/l10n.dart';

/// A product category. [id] is the exact value of the `category` field in
/// the Firestore `products` collection; `null` means "All".
class CategoryEntity {
  final String? id;
  final String Function() _label;

  const CategoryEntity._(this.id, this._label);

  /// Name in the current app language.
  String get label => _label();

  bool get isAll => id == null;

  static final all = CategoryEntity._(null, () => S.current.categoryAll);

  /// The category whose Firestore value is [id], or null if unknown.
  static CategoryEntity? byId(String id) {
    for (final category in values) {
      if (category.id == id) return category;
    }
    return null;
  }

  /// Every category used by the app's products, in display order.
  static final List<CategoryEntity> values = [
    all,
    CategoryEntity._('jubah', () => S.current.categoryJubah),
    CategoryEntity._('abaya', () => S.current.categoryAbaya),
    CategoryEntity._('kurta', () => S.current.categoryKurta),
    CategoryEntity._('kopiah-songkok', () => S.current.categoryKopiahSongkok),
    CategoryEntity._('perfume', () => S.current.categoryPerfume),
    CategoryEntity._('sejadah', () => S.current.categorySejadah),
    CategoryEntity._('haji-umrah', () => S.current.categoryHajiUmrah),
    CategoryEntity._('accessories', () => S.current.categoryAccessories),
  ];
}
