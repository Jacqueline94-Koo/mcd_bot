import 'package:flutter_test/flutter_test.dart';
import 'package:mcd_app/core/enum/enums.dart';
import 'package:mcd_app/features/order_management/presentation/controllers/order_controller.dart';

void main() {
  late OrderController controller;

  setUp(() {
    controller = OrderController();
  });

  group('Order Priority & Queue Logic', () {
    test('VIP orders should jump ahead of Normal orders but stay behind existing VIPs', () {
      controller.addOrder(OrderType.normal); // Order 1 - should go to [2]
      controller.addOrder(OrderType.vip); // Order 2 - should go to [0]
      controller.addOrder(OrderType.vip); // Order 3 - should go to [1]

      expect(controller.orders[0].id, 2);
      expect(controller.orders[1].id, 3);
      expect(controller.orders[2].id, 1);
    });
  });

  group('Bot Management & ID Logic', () {
    test('Bot IDs should reset correctly based on current count (10 -> 6 -> 7)', () {
      // Add 10 bots
      for (int i = 0; i < 10; i++) {
        controller.addBot();
      }
      expect(controller.bots.last.id, 10);

      // Remove 4 bots (leaves 6)
      for (int i = 0; i < 4; i++) {
        controller.removeBot();
      }
      expect(controller.bots.length, 6);
      expect(controller.bots.last.id, 6);

      // Add 1 more (should be ID 7)
      controller.addBot();
      expect(controller.bots.last.id, 7);
    });
  });

  group('Bot Removal Priority Logic', () {
    test('Should remove bot with Normal order before VIP order', () {
      controller.addBot(); // Bot 1
      controller.addBot(); // Bot 2

      controller.addOrder(OrderType.vip); // Assigned to Bot 1
      controller.addOrder(OrderType.normal); // Assigned to Bot 2

      // Act: Remove one bot
      controller.removeBot();

      // Assert: Bot 2 (Normal) removed, Bot 1 (VIP) remains
      expect(controller.bots.length, 1);
      expect(controller.bots[0].currentOrder?.type, OrderType.vip);
    });

    test('When removing VIP bots, the newest VIP order (highest order ID) should be removed first', () {
      controller.addBot(); // Bot 1
      controller.addBot(); // Bot 2

      controller.addOrder(OrderType.vip); // Order ID 1
      controller.addOrder(OrderType.vip); // Order ID 2

      // Act: Remove one bot
      controller.removeBot();

      // Assert: Bot with Order #2 (newest) should be removed
      expect(controller.bots.length, 1);
      expect(controller.bots[0].currentOrder?.id, 1);

      // Verify Order #2 returned to pending
      final isOrder2Pending = controller.orders.any((o) => o.id == 2 && o.status == OrderStatus.pending);
      expect(isOrder2Pending, true);
    });
  });
}
