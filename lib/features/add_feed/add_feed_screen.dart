import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import '../home/home_provider.dart';
import 'add_feed_provider.dart';

class AddFeedScreen extends ConsumerStatefulWidget {
  const AddFeedScreen({super.key});

  @override
  ConsumerState<AddFeedScreen> createState() => _AddFeedScreenState();
}

class _AddFeedScreenState extends ConsumerState<AddFeedScreen> {
  File? videoFile;
  File? imageFile;
  final descController = TextEditingController();
  List<int> selectedCategories = [];

  Future<void> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);

    if (result == null) return;

    final file = File(result.files.single.path!);

    if (!file.path.endsWith(".mp4")) {
      showError("Only MP4 videos allowed");
      return;
    }

    final controller = VideoPlayerController.file(file);
    await controller.initialize();

    if (controller.value.duration > const Duration(minutes: 5)) {
      showError("Video must be under 5 minutes");
      return;
    }

    videoFile = file;
    setState(() {});
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    imageFile = File(picked.path);
    setState(() {});
  }

  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final progress = ref.watch(uploadProgressProvider);
    final loading = ref.watch(addFeedProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Add Feed")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: pickVideo,
              child: const Text("Select Video"),
            ),

            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Select Thumbnail"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: descController,
              maxLines: 3,
              decoration: const InputDecoration(hintText: "Description"),
            ),

            const SizedBox(height: 20),

            categories.when(
              data:
                  (data) => Wrap(
                    spacing: 8,
                    children:
                        data.map<Widget>((cat) {
                          final id = cat["id"];
                          final selected = selectedCategories.contains(id);

                          return ChoiceChip(
                            label: Text(cat["name"]),
                            selected: selected,
                            onSelected: (_) {
                              setState(() {
                                if (selected) {
                                  selectedCategories.remove(id);
                                } else {
                                  selectedCategories.add(id);
                                }
                              });
                            },
                          );
                        }).toList(),
                  ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const SizedBox(),
            ),

            const SizedBox(height: 20),

            if (loading) LinearProgressIndicator(value: progress),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed:
                  loading
                      ? null
                      : () async {
                        if (videoFile == null ||
                            imageFile == null ||
                            descController.text.isEmpty ||
                            selectedCategories.isEmpty) {
                          showError("All fields are mandatory");
                          return;
                        }

                        await ref
                            .read(addFeedProvider.notifier)
                            .upload(
                              video: videoFile!,
                              image: imageFile!,
                              desc: descController.text,
                              categories: selectedCategories,
                            );

                        if (mounted) {
                          Navigator.pop(context);
                        }
                      },
              child: const Text("Upload"),
            ),
          ],
        ),
      ),
    );
  }
}
