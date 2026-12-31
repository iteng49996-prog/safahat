import 'package:safahat/l10n/app_localizations.dart';
import '../../domain/entities/order_status.dart';

extension OrderStatusLabel on OrderStatus {
  String tr(AppLocalizations l) => switch (this) {
        OrderStatus.preparing => l.statusPreparing,
        OrderStatus.shipped => l.statusShipped,
        OrderStatus.received => l.statusReceived,
      };
}
