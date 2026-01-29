import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mcd_app/core/enum/enums.dart';
import 'package:mcd_app/features/order_management/data/models/bot_model.dart';
import 'package:mcd_app/features/order_management/data/models/order_model.dart';

class OrderController extends ChangeNotifier {
  final List<Order> _orders = [];
  final List<CookingBot> _bots = [];

  int _orderCounter = 1;

  List<Order> get orders => _orders;
  List<CookingBot> get bots => _bots;

  void addOrder(OrderType type) {
    final newOrder = Order(id: _orderCounter++, type: type);
    if (type == OrderType.vip) {
      int lastVipIndex = _orders.lastIndexWhere((o) => o.type == OrderType.vip && o.status == OrderStatus.pending);
      _orders.insert(lastVipIndex != -1 ? lastVipIndex + 1 : 0, newOrder);
    } else {
      _orders.add(newOrder);
    }
    notifyListeners();
    _assignWork();
  }

  void addBot() {
    final newId = _bots.length + 1;
    _bots.add(CookingBot(newId));
    notifyListeners();
    _assignWork();
  }

  void removeBot() {
    if (_bots.isEmpty) return;

    int indexToRemove = -1;

    // 1. Find bot working on a Normal order
    indexToRemove = _bots.lastIndexWhere(
      (bot) => bot.status == BotStatus.working && bot.currentOrder?.type == OrderType.normal,
    );

    // 2. Find bot working on the NEWEST VIP order
    if (indexToRemove == -1) {
      List<int> vipBotIndices = [];
      for (int i = 0; i < _bots.length; i++) {
        if (_bots[i].status == BotStatus.working && _bots[i].currentOrder?.type == OrderType.vip) {
          vipBotIndices.add(i);
        }
      }

      if (vipBotIndices.isNotEmpty) {
        int newestVipId = -1;
        for (int index in vipBotIndices) {
          int currentId = _bots[index].currentOrder?.id ?? -1;
          if (currentId > newestVipId) {
            newestVipId = currentId;
            indexToRemove = index;
          }
        }
      }
    }

    // Idle bots
    if (indexToRemove == -1) {
      indexToRemove = _bots.length - 1;
    }

    // Perform removal and cleanup
    final bot = _bots.removeAt(indexToRemove);
    bot.timer?.cancel();

    if (bot.currentOrder != null) {
      // Move order back to pending
      bot.currentOrder!.status = OrderStatus.pending;
      bot.currentOrder = null;
    }

    notifyListeners();
    _assignWork();
  }

  void _assignWork() {
    for (var bot in _bots) {
      if (bot.status == BotStatus.idle) {
        try {
          final nextOrder = _orders.firstWhere((o) => o.status == OrderStatus.pending);
          _startCooking(bot, nextOrder);
        } catch (_) {}
      }
    }
  }

  void _startCooking(CookingBot bot, Order order) {
    bot.status = BotStatus.working;
    bot.currentOrder = order;
    order.status = OrderStatus.processing;
    notifyListeners();

    bot.timer = Timer(const Duration(seconds: 10), () {
      order.status = OrderStatus.completed;
      order.completedAt = DateTime.now();

      bot.status = BotStatus.idle;
      bot.currentOrder = null;

      notifyListeners();
      _assignWork();
    });
  }
}
