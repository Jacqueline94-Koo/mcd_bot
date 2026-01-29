import 'package:flutter/material.dart';
import 'package:mcd_app/core/enum/enums.dart';

import '../controllers/order_controller.dart';
import '../widgets/bot_panel_widget.dart';
import '../widgets/custom_elevated_button.dart';
import '../widgets/order_list_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final OrderController _controller = OrderController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  // Inside the build method of HomeScreen
  @override
  Widget build(BuildContext context) {
    final pendingOrders = _controller.orders.where((o) => o.status != OrderStatus.completed).toList();

    final completedOrders = _controller.orders.where((o) => o.status == OrderStatus.completed).toList()
      ..sort((a, b) => b.completedAt!.compareTo(a.completedAt!));

    return Scaffold(
      appBar: AppBar(title: const Text("McDonald's Auto-Cook")),
      body: Column(
        children: [
          _buildActionsOrder(),
          SizedBox(height: 10),
          const Divider(thickness: 1),
          SizedBox(height: 10),
          _buildActionsBot(),
          SizedBox(height: 8),
          BotPanelWidget(bots: _controller.bots),
          SizedBox(height: 10),
          const Divider(thickness: 1),
          SizedBox(height: 10),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: OrderListWidget(title: "PENDING", orders: pendingOrders),
                ),
                Expanded(
                  child: OrderListWidget(title: "COMPLETE", orders: completedOrders),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsOrder() {
    return Wrap(
      children: [
        CustomElevatedButton(label: "New Normal Order", onPressed: () => _controller.addOrder(OrderType.normal)),
        CustomElevatedButton(
          label: "New VIP Order",
          backgroundColor: Colors.amber[700],
          onPressed: () => _controller.addOrder(OrderType.vip),
        ),
      ],
    );
  }

  Widget _buildActionsBot() {
    return Wrap(
      children: [
        CustomElevatedButton(label: "+ Bot", backgroundColor: Colors.green[600], onPressed: _controller.addBot),
        CustomElevatedButton(label: "- Bot", backgroundColor: Colors.grey[800], onPressed: _controller.removeBot),
      ],
    );
  }
}
