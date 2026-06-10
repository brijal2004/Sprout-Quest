import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/reward_model.dart';
import '../utils/app_config.dart';
import '../widgets/star_widget.dart';
import '../services/sound_service.dart';
import 'balloon_pop_screen.dart';
import 'camera_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rewardModel = Provider.of<RewardModel>(context);
    SoundService().soundEnabled = rewardModel.soundEnabled;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlue.shade100, Colors.green.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header Row
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Mute / Unmute Button
                    IconButton(
                      iconSize: 45.0,
                      icon: Icon(
                        rewardModel.soundEnabled ? Icons.volume_up : Icons.volume_off,
                        color: Colors.green.shade700,
                      ),
                      onPressed: () {
                        rewardModel.toggleSound();
                      },
                    ),
                    const StarWidget(),
                  ],
                ),
              ),
              
              // Welcome & Mascot
              Expanded(
                flex: 4,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Mascot (Smiling Sprout)
                    Container(
                      height: 110,
                      width: 110,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.green.shade400, width: 4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.shade200.withOpacity(0.4),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          '🌱',
                          style: TextStyle(fontSize: 55),
                        ),
                      ),
                    )
                        .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat(reverse: true))
                        .scale(
                          duration: 1200.ms,
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1.08, 1.08),
                          curve: Curves.easeInOutSine,
                        )
                        .rotate(
                          duration: 1200.ms,
                          begin: -0.03,
                          end: 0.03,
                          curve: Curves.easeInOutSine,
                        ),
                    const SizedBox(height: 12.0),
                    Text(
                      'SproutQuest!',
                      style: TextStyle(
                        fontSize: 32.0,
                        fontWeight: FontWeight.w900,
                        color: Colors.green.shade800,
                        fontFamily: 'Comic Sans MS',
                        shadows: const [
                          Shadow(
                            color: Colors.white,
                            blurRadius: 4,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ).animate().fade(duration: 500.ms).scale(curve: Curves.elasticOut),
                    const SizedBox(height: 6.0),
                    Text(
                      'Let\'s learn and play together!',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown.shade700,
                        fontFamily: 'Comic Sans MS',
                      ),
                    ),
                  ],
                ),
              ),

              // Portals (Buttons)
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: GridView.count(
                    crossAxisCount: MediaQuery.of(context).size.width > 600 ? 2 : 1,
                    crossAxisSpacing: 16.0,
                    mainAxisSpacing: 16.0,
                    childAspectRatio: 2.2,
                    children: [
                      // Balloon Pop Game Card
                      _buildGameCard(
                        context: context,
                        title: 'Balloon Pop',
                        subtitle: 'Tap & Pop balloons!',
                        emoji: '🎈',
                        startColor: Colors.pink.shade300,
                        endColor: Colors.red.shade400,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const BalloonPopScreen()),
                          );
                        },
                      ),
                      // Nature Hunt Game Card
                      _buildGameCard(
                        context: context,
                        title: 'Nature Hunt',
                        subtitle: 'Find 5 Flowers!',
                        emoji: '🌸',
                        startColor: Colors.orange.shade300,
                        endColor: Colors.amber.shade500,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const CameraScreen()),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String emoji,
    required Color startColor,
    required Color endColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        SoundService().playPop();
        onTap();
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [startColor, endColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24.0),
          border: Border.all(color: Colors.white, width: 4),
          boxShadow: [
            BoxShadow(
              color: endColor.withOpacity(0.5),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Row(
            children: [
              // Game Emoji
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    emoji,
                    style: const TextStyle(fontSize: 36),
                  ),
                ),
              )
                  .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat(reverse: true))
                  .scale(
                    duration: 1500.ms,
                    begin: const Offset(0.9, 0.9),
                    end: const Offset(1.1, 1.1),
                    curve: Curves.easeInOutBack,
                  ),
              const SizedBox(width: 16.0),
              // Game Info
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 22.0,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        fontFamily: 'Comic Sans MS',
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.white.withOpacity(0.9),
                        fontFamily: 'Comic Sans MS',
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 24,
              ),
            ],
          ),
        ),
      )
          .animate()
          .slideX(begin: 0.1, duration: 400.ms, curve: Curves.easeOutBack)
          .fade(duration: 400.ms),
    );
  }
}
