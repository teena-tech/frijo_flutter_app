import '../../../core/network/api_client.dart';

class MyFeedRepository {
  Future<Map<String, dynamic>> getMyFeeds(int page) async {
    final response = await apiClient.dio.get(
      "my_feed",
      queryParameters: {"page": page},
    );

    return response.data;
  }
}
