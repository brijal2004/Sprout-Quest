import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/reward_model.dart';
import '../utils/app_config.dart';
import '../services/sound_service.dart';

class RewardScreen extends StatefulWidget {
  const RewardScreen({super.key});

  @override
  State<RewardScreen> createState() => _RewardScreenState();
}

class _RewardScreenState extends State<RewardScreen> {
  @override
  void initState() {
    super.initState();
    // Play celebratory music
    Future.microtask(() => SoundService().playSuccess());
  }

  @override
  Widget build(BuildContext context) {
    final rewardModel = Provider.of<RewardModel>(context, listen: false);
    final totalStars = rewardModel.totalStars;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade100, Colors.pink.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Confetti Overlay using Lottie
              Positioned.fill(
                child: Lottie.asset(
                  'assets/animations/confetti.json',
                  fit: BoxFit.cover,
                  repeat: true,
                ),
              ),

              // Rewards content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'CONGRATULATIONS!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 34.0,
                        fontWeight: FontWeight.w900,
                        color: Colors.purple.shade900,
                        fontFamily: 'Comic Sans MS',
                        letterSpacing: 2,
                        shadows: const [
                          Shadow(
                            color: Colors.white,
                            blurRadius: 10,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fade(duration: 400.ms)
                        .scale(begin: const Offset(0.5, 0.5), end: const Offset(1.0, 1.0), curve: Curves.elasticOut),
                    
                    const SizedBox(height: 8.0),
                    
                    Text(
                      'You Found All 5 Flowers!',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink.shade700,
                        fontFamily: 'Comic Sans MS',
                      ),
                    )
                        .animate()
                        .fade(delay: 200.ms, duration: 400.ms),

                    const SizedBox(height: 36.0),

                    // Golden Badge with a glow
                    Container(
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.amber.shade500, width: 8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.shade300.withOpacity(0.6),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          '🏅',
                          style: TextStyle(fontSize: 100),
                        ),
                      ),
                    )
                        .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat())
                        .rotate(duration: 10.seconds)
                        .animate()
                        .scale(
                          delay: 400.ms,
                          duration: 800.ms,
                          begin: const Offset(0.0, 0.0),
                          end: const Offset(1.0, 1.0),
                          curve: Curves.elasticOut,
                        ),

                    const SizedBox(height: 24.0),

                    Text(
                      'Golden Flower Badge Unlocked!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22.0,
                        fontWeight: FontWeight.w900,
                        color: Colors.amber.shade900,
                        fontFamily: 'Comic Sans MS',
                      ),
                    )
                        .animate()
                        .fade(delay: 600.ms, duration: 400.ms),

                    const SizedBox(height: 12.0),

                    // Star counter summary
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.purple.shade200, width: 3),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 36),
                          const SizedBox(width: 8),
                          Text(
                            'Total Stars: $totalStars',
                            style: TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w900,
                              color: Colors.purple.shade800,
                              fontFamily: 'Comic Sans MS',
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fade(delay: 800.ms, duration: 400.ms)
                        .slideY(begin: 0.2, curve: Curves.easeOutBack),

                    const SizedBox(height: 48.0),

                    // Play Again button
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple.shade400,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                        elevation: 8,
                        shadowColor: Colors.purple.shade300,
                      ),
                      onPressed: () {
                        SoundService().playPop();
                        // Reset search progress but keep star score
                        rewardModel.resetHunt();
                        Navigator.pop(context); // Go back to camera/home
                      },
                      child: const Text(
                        'Play Again!',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          fontFamily: 'Comic Sans MS',
                        ),
                      ),
                    )
                        .animate()
                        .fade(delay: 1.seconds, duration: 400.ms)
                        .scale(curve: Curves.elasticOut),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
