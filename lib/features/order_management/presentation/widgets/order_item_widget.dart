import 'package:flutter/material.dart';
import 'package:mcd_app/core/enum/enums.dart';
import 'package:mcd_app/features/order_management/data/models/order_model.dart';

class OrderItemWidget extends StatelessWidget {
  final Order order;
  const OrderItemWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2))],
        border: Border.all(
          color: order.status == OrderStatus.processing ? Colors.orange.withValues(alpha: 0.5) : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: order.type == OrderType.vip ? Colors.amber : Colors.blueGrey,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                order.type == OrderType.vip ? "VIP" : "N",
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Order #${order.id}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                _buildStatusText(),
              ],
            ),
          ),
          const SizedBox(width: 4),

          _buildTrailingAction(),
        ],
      ),
    );
  }

  Widget _buildStatusText() {
    if (order.status == OrderStatus.completed && order.completedAt != null) {
      final time = order.completedAt!;
      final formattedTime = "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
      return Text("Done: $formattedTime", style: TextStyle(color: Colors.grey.shade500, fontSize: 10));
    }

    return Text(
      order.status.name.toUpperCase(),
      style: TextStyle(
        color: order.status == OrderStatus.processing ? Colors.orange[800] : Colors.grey,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildTrailingAction() {
    if (order.status == OrderStatus.processing) {
      return const SizedBox(
        width: 15,
        height: 15,
        child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.orange)),
      );
    } else if (order.status == OrderStatus.completed) {
      return const Icon(Icons.check_circle, color: Colors.green, size: 20);
    }
    return const SizedBox.shrink();
  }
}
