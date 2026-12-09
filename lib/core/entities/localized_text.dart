import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

/// A text value stored in Firestore as a map: `{en: ..., ar: ..., my: ...}`.
///
/// Also accepts a plain string so older documents keep working.
class LocalizedText extends Equatable {
  final String en;
  final String ar;
  final String my;

  const LocalizedText({this.en = '', this.ar = '', this.my = ''});

  factory LocalizedText.fromJson(dynamic json) {
    if (json is Map) {
      return LocalizedText(
        en: json['en']?.toString() ?? '',
        ar: json['ar']?.toString() ?? '',
        my: json['my']?.toString() ?? '',
      );
    }
    if (json is String) {
      return LocalizedText(en: json, ar: json, my: json);
    }
    return const LocalizedText();
  }

  Map<String, dynamic> toJson() => {'en': en, 'ar': ar, 'my': my};

  /// Firestore map key (`en`, `ar`, `my`) for [languageCode], defaulting to
  /// the app's current locale. The app locale for Malay is `ms`, but the
  /// Firestore key is `my`. Use it to query e.g. `name.${currentKey()}`.
  static String currentKey([String? languageCode]) {
    final code =
        (languageCode ?? Intl.getCurrentLocale()).split(RegExp('[_-]')).first;
    return switch (code) {
      'ar' => 'ar',
      'ms' || 'my' => 'my',
      _ => 'en',
    };
  }

  /// Returns the text for [languageCode] (defaults to the app's current
  /// locale), falling back to en → ar → my when that language is empty.
  String resolve([String? languageCode]) {
    final preferred = switch (currentKey(languageCode)) {
      'ar' => ar,
      'my' => my,
      _ => en,
    };
    if (preferred.isNotEmpty) return preferred;
    return [en, ar, my].firstWhere((e) => e.isNotEmpty, orElse: () => '');
  }

  @override
  String toString() => resolve();

  @override
  List<Object?> get props => [en, ar, my];
}
