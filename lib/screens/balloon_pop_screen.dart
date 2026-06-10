import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/reward_model.dart';
import '../utils/app_config.dart';
import '../services/sound_service.dart';
import '../widgets/star_widget.dart';

class Balloon {
  double x; // Percentage of screen width (0.0 to 1.0)
  double y; // Offset from bottom of screen (in pixels)
  double speed;
  double size;
  Color color;
  bool isPopping = false;
  double popScale = 1.0;

  Balloon({
    required this.x,
    required this.y,
    required this.speed,
    required this.size,
    required this.color,
  });
}

class BalloonPopScreen extends StatefulWidget {
  const BalloonPopScreen({super.key});

  @override
  State<BalloonPopScreen> createState() => _BalloonPopScreenState();
}

class _BalloonPopScreenState extends State<BalloonPopScreen> {
  final Random _random = Random();
  final List<Balloon> _balloons = [];
  late Timer _gameTimer;
  double _screenHeight = 600;
  double _screenWidth = 400;

  final List<Color> _balloonColors = [
    Colors.red.shade400,
    Colors.blue.shade400,
    Colors.green.shade400,
    Colors.orange.shade400,
    Colors.purple.shade400,
    Colors.pink.shade400,
    Colors.yellow.shade600,
  ];

  @override
  void initState() {
    super.initState();
    // Initialize 6 balloons at random heights below the screen
    for (int i = 0; i < 6; i++) {
      _balloons.add(_generateRandomBalloon(startAtBottom: true));
    }

    // Game loop running at ~60fps (16 milliseconds)
    _gameTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (!mounted) return;
      setState(() {
        _updateBalloons();
      });
    });
  }

  @override
  void dispose() {
    _gameTimer.cancel();
    super.dispose();
  }

  Balloon _generateRandomBalloon({required bool startAtBottom}) {
    return Balloon(
      x: _random.nextDouble(),
      y: startAtBottom
          ? -_random.nextDouble() * 300 - 100 // Staggered starting heights below the screen
          : -100,
      speed: _random.nextDouble() * 2.0 + 1.5,
      size: _random.nextDouble() * 30.0 + 65.0, // Balloon sizes between 65 and 95
      color: _balloonColors[_random.nextInt(_balloonColors.length)],
    );
  }

  void _updateBalloons() {
    for (int i = 0; i < _balloons.length; i++) {
      final balloon = _balloons[i];
      if (balloon.isPopping) continue;

      // Float upwards
      balloon.y += balloon.speed;

      // Reset if it floats off the top of the screen
      if (balloon.y > _screenHeight + 150) {
        _balloons[i] = _generateRandomBalloon(startAtBottom: false);
      }
    }
  }

  void _popBalloon(int index, RewardModel model) {
    final balloon = _balloons[index];
    if (balloon.isPopping) return;

    setState(() {
      balloon.isPopping = true;
    });

    // Play popping sound
    SoundService().playPop();

    // Add star reward
    model.addStars(1);

    // Animate pop and reset balloon after a short delay
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      setState(() {
        _balloons[index] = _generateRandomBalloon(startAtBottom: false);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final rewardModel = Provider.of<RewardModel>(context, listen: false);
    _screenHeight = MediaQuery.of(context).size.height;
    _screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlue.shade100, Colors.lightBlue.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Beautiful sky background clouds
              Positioned(
                top: 50,
                left: -30,
                child: Icon(Icons.cloud, size: 100, color: Colors.white.withOpacity(0.8)),
              ),
              Positioned(
                top: 150,
                right: -40,
                child: Icon(Icons.cloud, size: 130, color: Colors.white.withOpacity(0.7)),
              ),
              Positioned(
                bottom: 100,
                left: 80,
                child: Icon(Icons.cloud, size: 80, color: Colors.white.withOpacity(0.4)),
              ),

              // Game Header
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Back Button styled like a child-friendly bubble
                    GestureDetector(
                      onTap: () {
                        SoundService().playPop();
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.green.shade300, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.shade100.withOpacity(0.5),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.green, size: 28),
                      ),
                    ),
                    const StarWidget(),
                  ],
                ),
              ),

              // Balloons Layer
              ...List.generate(_balloons.length, (index) {
                final balloon = _balloons[index];
                
                // Calculate position
                final leftPosition = balloon.x * (_screenWidth - balloon.size);
                final bottomPosition = balloon.y;

                if (balloon.isPopping) {
                  // Popping Balloon Animation
                  return Positioned(
                    left: leftPosition,
                    bottom: bottomPosition,
                    child: SizedBox(
                      width: balloon.size,
                      height: balloon.size * 1.3,
                      child: Center(
                        child: Icon(
                          Icons.brightness_7,
                          size: balloon.size * 1.2,
                          color: balloon.color,
                        )
                            .animate()
                            .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.8, 1.8), duration: 150.ms)
                            .fadeOut(duration: 150.ms),
                      ),
                    ),
                  );
                }

                // Regular Balloon Widget
                return Positioned(
                  left: leftPosition,
                  bottom: bottomPosition,
                  child: GestureDetector(
                    onTapDown: (_) => _popBalloon(index, rewardModel),
                    child: Container(
                      width: balloon.size,
                      height: balloon.size * 1.3,
                      color: Colors.transparent, // Capture taps in the transparent string area
                      child: Column(
                        children: [
                          // Balloon Body
                          Container(
                            width: balloon.size,
                            height: balloon.size * 1.1,
                            decoration: BoxDecoration(
                              color: balloon.color,
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(balloon.size),
                              gradient: RadialGradient(
                                colors: [
                                  Colors.white.withOpacity(0.6),
                                  balloon.color,
                                  balloon.color.withBlue(max(0, balloon.color.blue - 30)),
                                ],
                                center: const Alignment(-0.3, -0.3),
                                radius: 0.85,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: balloon.color.withOpacity(0.4),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                          ),
                          // Balloon Tie (Triangle shape)
                          CustomPaint(
                            size: Size(balloon.size * 0.15, balloon.size * 0.08),
                            painter: TrianglePainter(color: balloon.color),
                          ),
                          // Balloon String
                          Container(
                            width: 2,
                            height: balloon.size * 0.2,
                            color: Colors.grey.shade400,
                          ),
                        ],
                      ),
                    ),
                  )
                      .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat(reverse: true))
                      // Soft side-to-side drift to look natural
                      .slideX(
                        duration: (2000 + (index * 200)).ms,
                        begin: -0.05,
                        end: 0.05,
                        curve: Curves.easeInOutSine,
                      ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// Simple custom painter to draw the triangle tie under the balloon
class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width / 2, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
