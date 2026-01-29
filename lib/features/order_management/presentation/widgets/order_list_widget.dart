import 'package:flutter/material.dart';
import 'package:mcd_app/features/order_management/data/models/order_model.dart';
import 'package:mcd_app/features/order_management/presentation/widgets/order_item_widget.dart';

class OrderListWidget extends StatelessWidget {
  final String title;
  final List<Order> orders;

  const OrderListWidget({super.key, required this.title, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) => OrderItemWidget(order: orders[index]),
          ),
        ),
      ],
    );
  }
}
