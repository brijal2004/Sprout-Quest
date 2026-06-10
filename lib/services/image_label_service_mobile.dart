import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import 'image_label_service_interface.dart';

class ImageLabelServiceImpl implements ImageLabelService {
  @override
  Future<List<String>> labelImage(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    
    // Set confidence threshold to 0.5 for a child-friendly detection
    final ImageLabelerOptions options = ImageLabelerOptions(confidenceThreshold: 0.5);
    final imageLabeler = ImageLabeler(options: options);
    
    try {
      final List<ImageLabel> labels = await imageLabeler.processImage(inputImage);
      final List<String> result = labels.map((l) => l.label.toLowerCase()).toList();
      return result;
    } catch (e) {
      return ['error', e.toString()];
    } finally {
      imageLabeler.close();
    }
  }
}
