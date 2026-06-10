import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:provider/provider.dart';
import 'package:camera/camera.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/reward_model.dart';
import '../utils/app_config.dart';
import '../services/sound_service.dart';
import '../services/image_label_service.dart';
import '../widgets/star_widget.dart';
import '../widgets/progress_widget.dart';
import 'reward_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  bool _isProcessing = false;
  String? _statusMessage;
  bool _showCameraSelectMock = false;

  // Mock choices for Web/Simulator
  String _selectedMockObject = '🌸 Flower';
  final List<String> _mockObjects = ['🌸 Flower', '🌿 Green Leaf', '🪨 Gray Rock', '🚗 Red Toy Car'];

  final _imageLabelService = ImageLabelServiceWrapper();

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _initializeRealCamera();
    } else {
      setState(() {
        _showCameraSelectMock = true;
        _statusMessage = 'Web Simulator Active';
      });
    }
  }

  Future<void> _initializeRealCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        _cameraController = CameraController(
          _cameras![0],
          ResolutionPreset.medium,
          enableAudio: false,
        );
        await _cameraController!.initialize();
        if (mounted) {
          setState(() {
            _isCameraInitialized = true;
          });
        }
      } else {
        setState(() {
          _showCameraSelectMock = true;
          _statusMessage = 'No cameras found. Simulator active.';
        });
      }
    } catch (e) {
      setState(() {
        _showCameraSelectMock = true;
        _statusMessage = 'Camera error: $e. Simulator active.';
      });
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _captureAndScan(RewardModel model) async {
    if (_isProcessing) return;

    setState(() {
      _isProcessing = true;
      _statusMessage = 'Analyzing photo...';
    });

    List<String> labels = [];

    if (_isCameraInitialized && _cameraController != null) {
      try {
        final XFile image = await _cameraController!.takePicture();
        // Send image file path to labeling service
        labels = await _imageLabelService.labelImage(image.path);
      } catch (e) {
        debugPrint('Error taking picture: $e');
        labels = ['error', e.toString()];
      }
    } else {
      // Simulator mode
      await Future.delayed(const Duration(milliseconds: 1500));
      if (_selectedMockObject == '🌸 Flower') {
        labels = ['flower', 'rose', 'plant', 'nature'];
      } else if (_selectedMockObject == '🌿 Green Leaf') {
        labels = ['leaf', 'plant', 'nature', 'green'];
      } else if (_selectedMockObject == '🪨 Gray Rock') {
        labels = ['rock', 'stone', 'ground'];
      } else {
        labels = ['car', 'toy', 'plastic'];
      }
    }

    if (!mounted) return;

    // Check if the labels contain flower-related keywords
    final flowerKeywords = ['flower', 'plant', 'rose', 'tulip', 'daisy', 'sunflower', 'dandelion', 'petals'];
    final bool hasFlower = labels.any((label) => flowerKeywords.contains(label.toLowerCase()));

    setState(() {
      _isProcessing = false;
    });

    if (hasFlower) {
      // Success!
      model.incrementFlowers();
      SoundService().playSuccess();

      // Show success modal overlay
      _showResultOverlay(
        isSuccess: true,
        title: 'Wow! A Flower!',
        message: 'Great job! Sprout found a beautiful flower. You earned +10 stars! 🌟',
        objectFound: labels.firstWhere((label) => flowerKeywords.contains(label), orElse: () => 'flower'),
        onClosed: () {
          if (model.isHuntComplete) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const RewardScreen()),
            );
          } else {
            setState(() {
              _statusMessage = 'Find another flower!';
            });
          }
        },
      );
    } else {
      // Incorrect item
      SoundService().playPop();
      final String objectName = labels.isNotEmpty ? labels.first : 'object';

      _showResultOverlay(
        isSuccess: false,
        title: 'Not a Flower!',
        message: 'Sprout sees a "$objectName". Let\'s look around for a green plant with colorful flowers! 🌸',
        objectFound: objectName,
        onClosed: () {
          setState(() {
            _statusMessage = 'Try looking for a flower!';
          });
        },
      );
    }
  }

  void _showResultOverlay({
    required bool isSuccess,
    required String title,
    required String message,
    required String objectFound,
    required VoidCallback onClosed,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30.0),
              border: Border.all(
                color: isSuccess ? Colors.green.shade400 : Colors.orange.shade400,
                width: 4,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 15,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isSuccess ? '🎉' : '🔍',
                  style: const TextStyle(fontSize: 60),
                )
                    .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat(reverse: true))
                    .scale(
                      duration: 800.ms,
                      begin: const Offset(0.9, 0.9),
                      end: const Offset(1.15, 1.15),
                      curve: Curves.elasticOut,
                    ),
                const SizedBox(height: 12.0),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 26.0,
                    fontWeight: FontWeight.w900,
                    color: isSuccess ? Colors.green.shade700 : Colors.orange.shade700,
                    fontFamily: 'Comic Sans MS',
                  ),
                ),
                const SizedBox(height: 12.0),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                    fontFamily: 'Comic Sans MS',
                  ),
                ),
                const SizedBox(height: 20.0),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSuccess ? Colors.green.shade400 : Colors.orange.shade400,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    elevation: 5,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    onClosed();
                  },
                  child: const Text(
                    'Keep Going!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'Comic Sans MS',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final rewardModel = Provider.of<RewardModel>(context);
    final flowersFound = rewardModel.flowersFound;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade100, Colors.teal.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
                        ),
                        child: const Icon(Icons.arrow_back, color: Colors.green, size: 28),
                      ),
                    ),
                    const StarWidget(),
                  ],
                ),
              ),

              // Progress indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: const ProgressWidget(),
              ),

              const SizedBox(height: 16.0),

              // Viewfinder (Real Camera or Simulator)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.green.shade400, width: 5),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (_isCameraInitialized && _cameraController != null)
                            // Real Camera Feed
                            Center(
                              child: CameraPreview(_cameraController!),
                            )
                          else
                            // Web Simulator Viewfinder
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.green.shade300, Colors.yellow.shade100],
                                  begin: Alignment.topRight,
                                  end: Alignment.bottomLeft,
                                ),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      _selectedMockObject.split(' ')[0], // Show Emoji
                                      style: const TextStyle(fontSize: 100),
                                    )
                                        .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat(reverse: true))
                                        .scale(duration: 2.seconds, begin: const Offset(0.9, 0.9), end: const Offset(1.1, 1.1)),
                                    const SizedBox(height: 12.0),
                                    Text(
                                      _selectedMockObject.split(' ').sublist(1).join(' '),
                                      style: TextStyle(
                                        color: Colors.green.shade900,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900,
                                        fontFamily: 'Comic Sans MS',
                                        backgroundColor: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          // Target Bounding Box
                          Container(
                            margin: const EdgeInsets.all(40),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.yellow, width: 3, style: BorderStyle.solid),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),

                          // Camera Indicator Label
                          Positioned(
                            top: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                _statusMessage ?? 'Aim at a flower!',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          // Scanning overlay
                          if (_isProcessing)
                            Container(
                              color: Colors.black54,
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const CircularProgressIndicator(
                                      color: Colors.green,
                                      strokeWidth: 6,
                                    ),
                                    const SizedBox(height: 16.0),
                                    Text(
                                      'Analyzing Item...',
                                      style: TextStyle(
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        fontFamily: 'Comic Sans MS',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16.0),

              // Controls panel
              if (_showCameraSelectMock) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Mock Item: ',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.brown),
                      ),
                      const SizedBox(width: 8),
                      DropdownButton<String>(
                        value: _selectedMockObject,
                        iconEnabledColor: Colors.green,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                        items: _mockObjects.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          if (newValue != null) {
                            setState(() {
                              _selectedMockObject = newValue;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 16.0),

              // Capture Button
              GestureDetector(
                onTap: _isProcessing ? null : () => _captureAndScan(rewardModel),
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.green.shade400, width: 6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.shade200.withOpacity(0.5),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      height: 58,
                      width: 58,
                      decoration: BoxDecoration(
                        color: Colors.green.shade400,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                ),
              )
                  .animate(onPlay: isTestingMode ? null : (controller) => controller.repeat(reverse: true))
                  .scale(
                    duration: 1200.ms,
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1.05, 1.05),
                    curve: Curves.easeInOutSine,
                  ),

              const SizedBox(height: 24.0),
            ],
          ),
        ),
      ),
    );
  }
}
