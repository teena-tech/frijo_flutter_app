import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'home_provider.dart';
import 'video_player_widget.dart';

class FeedCard extends ConsumerWidget {
  final dynamic feed;

  const FeedCard({super.key, required this.feed});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeId = ref.watch(activeVideoProvider);

    final isActive = activeId == feed["id"].toString();

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              ref.read(activeVideoProvider.notifier).state =
                  feed["id"].toString();
            },
            child:
                isActive
                    ? CustomVideoPlayer(url: feed["video"], isActive: isActive)
                    : ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.network(
                        feed["thumbnail"],
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(feed["description"] ?? ""),
          ),
        ],
      ),
    );
  }
}
