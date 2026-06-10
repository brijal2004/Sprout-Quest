import 'image_label_service_stub.dart'
    if (dart.library.html) 'image_label_service_web.dart'
    if (dart.library.io) 'image_label_service_mobile.dart';

import 'image_label_service_interface.dart';

class ImageLabelServiceWrapper implements ImageLabelService {
  final _impl = ImageLabelServiceImpl();

  @override
  Future<List<String>> labelImage(String imagePath) {
    return _impl.labelImage(imagePath);
  }
}
