import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home_repository.dart';

final homeRepositoryProvider = Provider((ref) => HomeRepository());

final categoriesProvider = FutureProvider<List<dynamic>>((ref) async {
  final repo = ref.read(homeRepositoryProvider);
  return repo.getCategories();
});

final feedsProvider = FutureProvider<List<dynamic>>((ref) async {
  final repo = ref.read(homeRepositoryProvider);
  return repo.getFeeds();
});

final activeVideoProvider = StateProvider<String?>((ref) => null);
