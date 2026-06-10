import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/reward_model.dart';

class ProgressWidget extends StatelessWidget {
  const ProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RewardModel>(
      builder: (context, rewardModel, child) {
        final flowersFound = rewardModel.flowersFound;

        // Custom colors for found flowers
        final flowerColors = [
          Colors.pink.shade300,
          Colors.orange.shade300,
          Colors.yellow.shade400,
          Colors.lightBlue.shade300,
          Colors.purple.shade300,
        ];

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(24.0),
            border: Border.all(color: Colors.green.shade200, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.green.shade100.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Flowers Found: $flowersFound / 5',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700,
                  fontFamily: 'Comic Sans MS',
                ),
              ),
              const SizedBox(height: 12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  final isFound = index < flowersFound;
                  
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: Icon(
                      Icons.local_florist,
                      size: 40.0,
                      color: isFound ? flowerColors[index] : Colors.grey.shade300,
                    )
                        .animate(
                          target: isFound ? 1.0 : 0.0,
                        )
                        .scale(
                          duration: 400.ms,
                          begin: const Offset(1.0, 1.0),
                          end: const Offset(1.3, 1.3),
                          curve: Curves.bounceOut,
                        )
                        .then()
                        .scale(
                          duration: 200.ms,
                          begin: const Offset(1.3, 1.3),
                          end: const Offset(1.0, 1.0),
                        ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
