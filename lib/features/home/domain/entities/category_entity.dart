import 'package:equatable/equatable.dart';

import '../../../../core/entities/localized_text.dart';
import '../../../../generated/l10n.dart';

/// A product category, loaded from the Firestore `categories` collection.
/// [id] is the doc id and the exact value of products' `category` field;
/// `null` means "All".
class CategoryEntity extends Equatable {
  final String? id;
  final LocalizedText name;

  /// Position in the chips row (smaller first).
  final int order;

  /// Optional image/icon URL for the category.
  final String? image;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.order = 0,
    this.image,
  });

  /// The "All" chip (not stored in Firestore).
  static const all = CategoryEntity(id: null, name: LocalizedText());

  bool get isAll => id == null;

  /// Name in the current app language.
  String get label => isAll ? S.current.categoryAll : name.resolve();

  // Compared by id so a category from the fallback list equals the same
  // category loaded from Firestore (keeps the selected chip selected).
  @override
  List<Object?> get props => [id];
}
