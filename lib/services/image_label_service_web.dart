import 'dart:math';
import 'image_label_service_interface.dart';

class ImageLabelServiceImpl implements ImageLabelService {
  final _random = Random();

  @override
  Future<List<String>> labelImage(String imagePath) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // Simulate detecting a flower 85% of the time, and something else 15% of the time
    if (_random.nextDouble() < 0.85) {
      return ['flower', 'rose', 'plant', 'nature', 'petals'];
    } else {
      return ['rock', 'ground', 'stone', 'shoe'];
    }
  }
}
