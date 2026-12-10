import '../../../../generated/l10n.dart';

/// How the customer pays (chosen on the Shipping step).
enum PaymentType {
  cashOnDelivery,
  payOnline;

  String get title => switch (this) {
        cashOnDelivery => S.current.cashOnDelivery,
        payOnline => S.current.payOnline,
      };

  String get subtitle => switch (this) {
        cashOnDelivery => S.current.codSubtitle,
        payOnline => S.current.payOnlineSubtitle,
      };
}
