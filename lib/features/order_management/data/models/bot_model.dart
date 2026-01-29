import 'dart:async';

import 'package:mcd_app/core/enum/enums.dart';

import 'order_model.dart';

class CookingBot {
  final int id;
  BotStatus status;
  Order? currentOrder;
  Timer? timer;

  CookingBot(this.id) : status = BotStatus.idle;
}
