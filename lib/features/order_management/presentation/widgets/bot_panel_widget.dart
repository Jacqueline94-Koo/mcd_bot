import 'package:flutter/material.dart';
import 'package:mcd_app/core/enum/enums.dart';
import 'package:mcd_app/features/order_management/data/models/bot_model.dart';

class BotPanelWidget extends StatelessWidget {
  final List<CookingBot> bots;
  const BotPanelWidget({super.key, required this.bots});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: SizedBox(
        height: 80,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: bots.length,
          itemBuilder: (context, index) {
            final bot = bots[index];
            return Card(
              color: bot.status == BotStatus.working ? Colors.orange[50] : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(children: [const Icon(Icons.soup_kitchen_rounded), Text("Bot ${bot.id}")]),
              ),
            );
          },
        ),
      ),
    );
  }
}
