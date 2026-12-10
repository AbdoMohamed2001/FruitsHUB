// Downloads every product image referenced in Firestore to this PC.
//
// Run from the project root:
//   dart run tool/download_product_images.dart
//
// Output (same layout the app uploads to Firebase Storage):
//   product_images/products/<category>/<productId>/gallery/01.jpg ...
//   product_images/products/<category>/<productId>/colors/<colour>.jpg
//   product_images/manifest.json   (product -> files -> original URL)
//
// Reads Firestore through its REST API with the app's web API key
// (products are publicly readable). Files already downloaded are skipped,
// so it's safe to run again — handy as a backup of the Storage images.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fruits_app/core/utils/functions/product_image_paths.dart';

const _projectId = 'fruitshub-f3682';
const _apiKey = 'AIzaSyDAgdeKHXIzHPWZvAldl0CkmPEHWWUAVcc';
const _outDir = 'product_images';
const _parallel = 6;

final _client = HttpClient()..connectionTimeout = const Duration(seconds: 20);

Future<void> main() async {
  final products = await _loadProducts();
  stdout.writeln('Found ${products.length} products.');

  final jobs = <PlannedImage>[];
  final manifest = <String, dynamic>{};
  for (final product in products) {
    final plan = planProductImages(product);
    if (plan.images.isEmpty) continue;
    manifest[plan.productId] = {
      'category': plan.category,
      'files': {for (final image in plan.images) image.path: image.url},
    };
    jobs.addAll(plan.images);
  }

  stdout
      .writeln('Downloading ${jobs.length} images with $_parallel workers...');
  var done = 0, failed = 0, skipped = 0;
  final queue = List.of(jobs);

  Future<void> worker() async {
    while (queue.isNotEmpty) {
      final job = queue.removeLast();
      final file = File('$_outDir/${job.path}');
      if (file.existsSync() && file.lengthSync() > 0) {
        skipped++;
      } else {
        try {
          await file.parent.create(recursive: true);
          await file.writeAsBytes(await _getBytes(job.url));
          done++;
        } catch (e) {
          failed++;
          stderr.writeln('  failed: ${job.url} ($e)');
        }
      }
      final total = done + failed + skipped;
      if (total % 50 == 0) stdout.writeln('  $total / ${jobs.length}');
    }
  }

  await Future.wait(List.generate(_parallel, (_) => worker()));
  await Directory(_outDir).create(recursive: true);
  await File('$_outDir/manifest.json')
      .writeAsString(const JsonEncoder.withIndent('  ').convert(manifest));
  _client.close();
  stdout.writeln('Done: $done downloaded, $skipped already there, '
      '$failed failed.\nSaved to ${Directory(_outDir).absolute.path}');
}

// ── Loading products ────────────────────────────────────────────────────

Future<List<Map<String, dynamic>>> _loadProducts() => _loadFromFirestore();

Future<List<Map<String, dynamic>>> _loadFromFirestore() async {
  final result = <Map<String, dynamic>>[];
  String? pageToken;
  do {
    final uri = Uri.https(
      'firestore.googleapis.com',
      '/v1/projects/$_projectId/databases/(default)/documents/products',
      {
        'pageSize': '300',
        'key': _apiKey,
        if (pageToken != null) 'pageToken': pageToken,
      },
    );
    final body = jsonDecode(utf8.decode(await _getBytes(uri.toString())))
        as Map<String, dynamic>;
    for (final doc in (body['documents'] as List? ?? const [])) {
      final fields = _decodeFields(doc['fields'] as Map? ?? const {});
      fields['productId'] ??= (doc['name'] as String).split('/').last;
      result.add(fields);
    }
    pageToken = body['nextPageToken'] as String?;
  } while (pageToken != null);
  stdout.writeln('Read products from Firestore.');
  return result;
}

/// Firestore REST values ({"stringValue": "x"} ...) -> plain Dart values.
Map<String, dynamic> _decodeFields(Map fields) =>
    {for (final e in fields.entries) e.key as String: _decodeValue(e.value)};

dynamic _decodeValue(dynamic v) {
  if (v is! Map) return null;
  if (v.containsKey('stringValue')) return v['stringValue'];
  if (v.containsKey('integerValue')) return int.parse(v['integerValue']);
  if (v.containsKey('doubleValue')) return v['doubleValue'];
  if (v.containsKey('booleanValue')) return v['booleanValue'];
  if (v.containsKey('timestampValue')) return v['timestampValue'];
  if (v.containsKey('arrayValue')) {
    final values = v['arrayValue']['values'] as List? ?? const [];
    return [for (final x in values) _decodeValue(x)];
  }
  if (v.containsKey('mapValue')) {
    return _decodeFields(v['mapValue']['fields'] as Map? ?? const {});
  }
  return null;
}

// ── HTTP ────────────────────────────────────────────────────────────────

Future<List<int>> _getBytes(String url) async {
  final request = await _client.getUrl(Uri.parse(url));
  final response = await request.close().timeout(const Duration(seconds: 60));
  if (response.statusCode != 200) {
    await response.drain<void>();
    throw HttpException('HTTP ${response.statusCode}');
  }
  final bytes = <int>[];
  await for (final chunk in response) {
    bytes.addAll(chunk);
  }
  return bytes;
}
