import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';

class VideoService {
  final ImagePicker _picker = ImagePicker();

  // Hàm chọn video từ nguồn (Camera hoặc Gallery)
  Future<XFile?> pickVideo(ImageSource source) async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: source,
        maxDuration: const Duration(minutes: 10),
      );
      return video;
    } catch (e) {
      debugPrint("Lỗi VideoService: $e");
      return null;
    }
  }
}