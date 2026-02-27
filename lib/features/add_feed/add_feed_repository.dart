import 'dart:io';
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';

class AddFeedRepository {
  Future<void> uploadFeed({
    required File video,
    required File image,
    required String desc,
    required List<int> categories,
    required Function(int, int) onProgress,
  }) async {
    final formData = FormData();

    formData.files.add(
      MapEntry("video", await MultipartFile.fromFile(video.path)),
    );

    formData.files.add(
      MapEntry("image", await MultipartFile.fromFile(image.path)),
    );

    formData.fields.add(MapEntry("desc", desc));

    for (int id in categories) {
      formData.fields.add(MapEntry("category", id.toString()));
    }

    final response = await apiClient.dio.post(
      "my_feed",
      data: formData,
      onSendProgress: onProgress,
    );

    print("UPLOAD RESPONSE: ${response.data}");
  }
}
