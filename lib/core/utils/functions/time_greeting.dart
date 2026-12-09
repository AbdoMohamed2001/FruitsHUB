import '../../../generated/l10n.dart';

/// Greeting for the current time, in the app's language:
/// 05:00–17:59 "Good morning", otherwise "Good night".
String timeGreeting(S s, [DateTime? now]) {
  final hour = (now ?? DateTime.now()).hour;
  return hour >= 5 && hour < 18 ? s.goodMorning : s.goodNight;
}
