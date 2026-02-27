import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../home/feed_card.dart';

import 'my_feed_provider.dart';

class MyFeedScreen extends ConsumerStatefulWidget {
  const MyFeedScreen({super.key});

  @override
  ConsumerState<MyFeedScreen> createState() => _MyFeedScreenState();
}

class _MyFeedScreenState extends ConsumerState<MyFeedScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() => ref.read(myFeedProvider.notifier).loadInitial());

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        ref.read(myFeedProvider.notifier).loadMore();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final feeds = ref.watch(myFeedProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("My Feeds")),
      body:
          feeds.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: feeds.length,
                itemBuilder: (_, i) => FeedCard(feed: feeds[i]),
              ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
