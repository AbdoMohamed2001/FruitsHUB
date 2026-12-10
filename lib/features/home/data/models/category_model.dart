import '../../../../core/entities/localized_text.dart';
import '../../domain/entities/category_entity.dart';

/// Firestore shape of `categories/{id}`:
/// `{name: {en, ar, my}, order: 1, isActive: true, image: "https://..."}`
class CategoryModel {
  final String id;
  final LocalizedText name;
  final int order;
  final bool isActive;
  final String? image;

  CategoryModel({
    required this.id,
    required this.name,
    this.order = 0,
    this.isActive = true,
    this.image,
  });

  factory CategoryModel.fromJson(String id, Map<String, dynamic> json) {
    final image = json['image']?.toString();
    return CategoryModel(
      id: id,
      name: LocalizedText.fromJson(json['name']),
      order: (json['order'] as num?)?.toInt() ?? 0,
      isActive: (json['isActive'] as bool?) ?? true,
      image: image == null || image.isEmpty ? null : image,
    );
  }

  factory CategoryModel.fromEntity(CategoryEntity entity) => CategoryModel(
        id: entity.id!,
        name: entity.name,
        order: entity.order,
        image: entity.image,
      );

  Map<String, dynamic> toJson() => {
        'name': name.toJson(),
        'order': order,
        'isActive': isActive,
        if (image != null) 'image': image,
      };

  CategoryEntity toEntity() =>
      CategoryEntity(id: id, name: name, order: order, image: image);
}
