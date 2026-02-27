import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'add_feed_repository.dart';

final uploadProgressProvider = StateProvider<double>((ref) => 0);

final addFeedRepositoryProvider = Provider((ref) => AddFeedRepository());

class AddFeedNotifier extends StateNotifier<bool> {
  AddFeedNotifier(this.ref) : super(false);

  final Ref ref;

  Future<void> upload({
    required File video,
    required File image,
    required String desc,
    required List<int> categories,
  }) async {
    state = true;

    final repo = ref.read(addFeedRepositoryProvider);

    await repo.uploadFeed(
      video: video,
      image: image,
      desc: desc,
      categories: categories,
      onProgress: (sent, total) {
        ref.read(uploadProgressProvider.notifier).state = sent / total;
      },
    );

    state = false;
  }
}

final addFeedProvider = StateNotifierProvider<AddFeedNotifier, bool>(
  (ref) => AddFeedNotifier(ref),
);
