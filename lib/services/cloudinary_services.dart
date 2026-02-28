import 'dart:io';
import 'package:dio/dio.dart';

class CloudinaryService {
  final String cloudName = "dqgnexaj5";
  final String uploadPreset = "gurdian_x";

  /// رفع الفيديو على Cloudinary
  Future<String?> uploadVideo(File file) async {
    final url = "https://api.cloudinary.com/v1_1/$cloudName/video/upload";

    try {
      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(file.path),
        "upload_preset": uploadPreset,
      });

      final response = await Dio().post(url, data: formData);

      if (response.statusCode == 200) {
        return response.data["secure_url"];
      } else {
        print("Cloudinary upload failed: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Cloudinary upload error: $e");
      return null;
    }
  }
}