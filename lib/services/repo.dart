import 'dart:io';

import 'package:mn/services/cloudinary_services.dart';
import 'package:mn/services/fire_store.dart';


class EventRepository {
  final CloudinaryService _cloudinaryService = CloudinaryService();
  final FirestoreService _firestoreService = FirestoreService();

  Future<void> uploadAndSaveEvent(File file, String userId) async {
    final videoUrl = await _cloudinaryService.uploadVideo(file);

    if (videoUrl != null) {
      await _firestoreService.saveEvent(
        userId: userId,
        videoUrl: videoUrl,
        type: "camera_event",
      );
    }
  }
}