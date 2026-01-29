import 'package:mcd_app/core/enum/enums.dart';

class Order {
  final int id;
  final OrderType type; // VIP || normal
  OrderStatus status; // pending || processing || done
  DateTime? completedAt; // Track completion time

  Order({required this.id, required this.type, this.status = OrderStatus.pending, this.completedAt});
}
