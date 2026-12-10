// Pure Dart (no Flutter imports) so both the app and
// tool/download_product_images.dart use exactly the same folder layout:
//
//   products/<category>/<productId>/gallery/01.jpg, 02.jpg ...
//   products/<category>/<productId>/colors/<colour>.jpg

/// One image to store: its path (relative, e.g. inside the Storage bucket)
/// and the URL it currently comes from.
class PlannedImage {
  const PlannedImage(this.path, this.url);
  final String path;
  final String url;
}

class ProductImagePlan {
  const ProductImagePlan(this.productId, this.category, this.images);
  final String productId;
  final String category;
  final List<PlannedImage> images;
}

/// Gallery images keep their order (01, 02 ...). Each colour gets its
/// variant image; a URL already in the gallery isn't stored twice.
ProductImagePlan planProductImages(Map<String, dynamic> product) {
  final productId = (product['productId'] ?? product['docId'] ?? '').toString();
  final category = imageSlug((product['category'] ?? '').toString());
  final base = 'products/${category.isEmpty ? 'uncategorized' : category}/'
      '${imageSlug(productId)}';
  final images = <PlannedImage>[];
  final seen = <String>{};

  final gallery =
      (product['images'] as List?)?.whereType<String>().toList() ?? const [];
  for (var i = 0; i < gallery.length; i++) {
    final url = gallery[i];
    if (url.isEmpty || !seen.add(url)) continue;
    final n = (i + 1).toString().padLeft(2, '0');
    images.add(PlannedImage('$base/gallery/$n${imageExtension(url)}', url));
  }

  final colorSeen = <String>{};
  final variants = (product['variants'] as List?) ?? const [];
  for (final v in variants.whereType<Map>()) {
    final color = v['color']?.toString();
    final url = v['image']?.toString();
    if (color == null || url == null || url.isEmpty) continue;
    if (!colorSeen.add(color) || !seen.add(url)) continue;
    images.add(PlannedImage(
        '$base/colors/${imageSlug(color)}${imageExtension(url)}', url));
  }
  return ProductImagePlan(productId, category, images);
}

/// "Dark Blue" -> "dark-blue".
String imageSlug(String s) => s
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
    .replaceAll(RegExp(r'^-+|-+$'), '');

/// File extension from the URL path (.jpg / .png / .webp), .jpg by default.
String imageExtension(String url) {
  final path = Uri.tryParse(url)?.path.toLowerCase() ?? '';
  for (final e in ['.jpg', '.jpeg', '.png', '.webp']) {
    if (path.endsWith(e)) return e == '.jpeg' ? '.jpg' : e;
  }
  return '.jpg';
}

/// Content type for an image path.
String imageContentType(String path) {
  if (path.endsWith('.png')) return 'image/png';
  if (path.endsWith('.webp')) return 'image/webp';
  return 'image/jpeg';
}
