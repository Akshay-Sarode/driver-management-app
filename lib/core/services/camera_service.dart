import 'package:image_picker/image_picker.dart';
import '../errors/exceptions.dart';

abstract class CameraService {
  Future<XFile?> takePicture();
}

class CameraServiceImpl implements CameraService {
  final ImagePicker _picker;

  CameraServiceImpl(this._picker);

  @override
  Future<XFile?> takePicture() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 50, // Compress
      );
      return photo;
    } catch (e) {
      throw ServiceException('Failed to capture image: $e');
    }
  }
}
