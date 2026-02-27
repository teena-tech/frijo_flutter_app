import '../../../core/network/api_client.dart';

class HomeRepository {
  Future<List<dynamic>> getCategories() async {
    final response = await apiClient.dio.get("category_list");
    return response.data;
  }

  Future<List<dynamic>> getFeeds() async {
    final response = await apiClient.dio.get("home");
    return response.data;
  }
}
