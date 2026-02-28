import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  Future<void> saveEvent({
  required String userId,
  required String videoUrl,
  required String type,
}) async {
  try {
    await FirebaseFirestore.instance.collection("events").add({
      "userId": userId,
      "videoUrl": videoUrl,
      "type": type,
      "createdAt": FieldValue.serverTimestamp(),
    });
    print("Saved to Firestore successfully!");
  } catch (e) {
    print("Firestore save error: $e");
  }
}
}