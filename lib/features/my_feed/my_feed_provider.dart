import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'my_feed_repository.dart';

final myFeedRepositoryProvider = Provider((ref) => MyFeedRepository());

class MyFeedNotifier extends StateNotifier<List<dynamic>> {
  MyFeedNotifier(this.ref) : super([]);

  final Ref ref;

  int _page = 1;
  bool hasMore = true;
  bool isLoading = false;

  Future<void> loadInitial() async {
    _page = 1;
    hasMore = true;
    state = [];
    await loadMore();
  }

  Future<void> loadMore() async {
    if (!hasMore || isLoading) return;

    isLoading = true;

    final repo = ref.read(myFeedRepositoryProvider);
    final response = await repo.getMyFeeds(_page);

    final List<dynamic> newFeeds = response["data"];

    if (newFeeds.isEmpty) {
      hasMore = false;
    } else {
      _page++;
      state = [...state, ...newFeeds];
    }

    isLoading = false;
  }
}

final myFeedProvider = StateNotifierProvider<MyFeedNotifier, List<dynamic>>(
  (ref) => MyFeedNotifier(ref),
);
