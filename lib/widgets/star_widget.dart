import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/reward_model.dart';
import '../utils/app_config.dart';

class StarWidget extends StatelessWidget {
  const StarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RewardModel>(
      builder: (context, rewardModel, child) {
        final stars = rewardModel.totalStars;
        
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: Colors.amber.shade100,
            borderRadius: BorderRadius.circular(30.0),
            border: Border.all(color: Colors.amber.shade400, width: 3.0),
            boxShadow: [
              BoxShadow(
                color: Colors.amber.shade200.withOpacity(0.5),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.star,
                color: Colors.amber,
                size: 30.0,
              )
                  .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat(reverse: true))
                  .scale(
                    duration: 800.ms,
                    begin: const Offset(0.9, 0.9),
                    end: const Offset(1.2, 1.2),
                    curve: Curves.easeInOutBack,
                  ),
              const SizedBox(width: 8.0),
              Text(
                '$stars',
                style: const TextStyle(
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                  fontFamily: 'Comic Sans MS', // Fallback for playful text
                ),
              )
                  .animate(key: ValueKey(stars))
                  .scale(
                    duration: 300.ms,
                    begin: const Offset(1.0, 1.0),
                    end: const Offset(1.4, 1.4),
                    curve: Curves.elasticOut,
                  ),
            ],
          ),
        );
      },
    );
  }
}
