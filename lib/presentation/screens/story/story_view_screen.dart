import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import 'package:path_provider/path_provider.dart';
import '../../../data/models/story_model.dart';
import '../../../data/repositories/story_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../core/services/local_image_processor.dart';
import '../../../core/services/ai_service.dart';

class StoryViewScreen extends ConsumerStatefulWidget {
  final String storyId;
  final Story? localStory;

  const StoryViewScreen({
    super.key,
    required this.storyId,
    this.localStory,
  });

  @override
  ConsumerState<StoryViewScreen> createState() => _StoryViewScreenState();
}

class _StoryViewScreenState extends ConsumerState<StoryViewScreen> {
  bool _isLiked = false;
  bool _isLoading = false;
  VideoPlayerController? _videoController;

  @override
  void initState() {
    super.initState();
    if (widget.localStory == null) {
      _incrementViewCount();
    }
  }

  Future<void> _incrementViewCount() async {
    await ref.read(storyRepositoryProvider).incrementViewCount(widget.storyId);
  }

  Future<void> _toggleLike(Story story) async {
    if (widget.localStory != null) return;

    final userId = ref.read(userRepositoryProvider).currentUser?.uid;
    if (userId == null) return;

    setState(() {
      _isLiked = !_isLiked;
    });

    try {
      await ref.read(storyRepositoryProvider).toggleLike(story.id, userId);
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLiked = !_isLiked;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to update like status')),
        );
      }
    }
  }

  void _editStory(Story story) {
    if (widget.localStory != null) return;
    context.push('/story/${story.id}/edit');
  }

  Future<void> _generateVideo(
      Story story, List<PhotoSequenceItem> sequence) async {
    setState(() => _isLoading = true);

    try {
      final tempDir = await getTemporaryDirectory();
      final outputPath = '${tempDir.path}/story_video.mp4';

      // Create FFmpeg command for video generation
      String command = '-y '; // Overwrite output file if exists

      // Add each photo with its duration and transition
      for (var i = 0; i < sequence.length; i++) {
        final item = sequence[i];
        final photo = story.photoUrls[item.index];

        // Add input photo
        command += '-loop 1 -t ${item.duration} -i "$photo" ';

        // Add transition if not the last photo
        if (i < sequence.length - 1 && item.transition != 'none') {
          command += '-t ${item.duration} ';
        }
      }

      // Add filter complex for transitions and scaling
      command += '-filter_complex "';
      for (var i = 0; i < sequence.length; i++) {
        // Scale input to 1280x720 and pad with white background
        command +=
            '[$i:v]scale=1280:720:force_original_aspect_ratio=decrease,pad=1280:720:(ow-iw)/2:(oh-ih)/2:white[v$i];';

        if (i < sequence.length - 1) {
          final item = sequence[i];
          if (item.transition == 'fade') {
            command +=
                '[v$i][v${i + 1}]xfade=transition=fade:duration=1:offset=${item.duration}[v${i + 1}tmp];';
          } else if (item.transition == 'dissolve') {
            command +=
                '[v$i][v${i + 1}]xfade=transition=dissolve:duration=1:offset=${item.duration}[v${i + 1}tmp];';
          }
        }
      }
      command += '" ';

      // Set output parameters
      command += '-c:v libx264 -pix_fmt yuv420p -r 30 "$outputPath"';

      // Execute FFmpeg command
      await FFmpegKit.execute(command);

      // Update the story with the video path
      if (mounted) {
        setState(() {
          _videoController = VideoPlayerController.file(File(outputPath))
            ..initialize().then((_) {
              setState(() {});
              _videoController?.play();
            });
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to generate video: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userId = ref.watch(userRepositoryProvider).currentUser?.uid;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          if (widget.localStory != null)
            Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: IconButton(
                icon: const Icon(Icons.refresh),
                color: Colors.black87,
                tooltip: 'Regenerate Story',
                onPressed: () => _regenerateStory(story),
              ),
            ),
          if (story.userId == userId && widget.localStory == null)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _editStory(story),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : widget.localStory != null
              ? _buildStoryView(widget.localStory!, userId)
              : StreamBuilder<Story>(
                  stream: ref
                      .watch(storyRepositoryProvider)
                      .getStoryById(widget.storyId),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('Error: ${snapshot.error}'),
                      );
                    }

                    if (!snapshot.hasData) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    return _buildStoryView(snapshot.data!, userId);
                  },
                ),
    );
  }

  Widget _buildStoryView(Story story, String? userId) {
    _isLiked = userId != null && story.likes.contains(userId);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: widget.localStory != null
                ? Image.file(
                    File(story.photoUrls.first),
                    fit: BoxFit.cover,
                  )
                : Image.network(
                    story.photoUrls.first,
                    fit: BoxFit.cover,
                  ),
          ),
        ),
        if (_videoController != null && _videoController!.value.isInitialized)
          SliverToBoxAdapter(
            child: AspectRatio(
              aspectRatio: _videoController!.value.aspectRatio,
              child: VideoPlayer(_videoController!),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  story.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16),
                    const SizedBox(width: 4),
                    Text(story.location),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  story.narrative,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 16),
                if (widget.localStory == null)
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          color: _isLiked ? Colors.red : null,
                        ),
                        onPressed: () => _toggleLike(story),
                      ),
                      Text('${story.likes.length}'),
                      const SizedBox(width: 16),
                      const Icon(Icons.remove_red_eye),
                      const SizedBox(width: 4),
                      Text('${story.viewCount}'),
                    ],
                  ),
                const SizedBox(height: 16),
                if (story.tags.isNotEmpty) ...[
                  const Text('Tags:'),
                  Wrap(
                    spacing: 8,
                    children: story.tags
                        .map((tag) => Chip(
                              label: Text(tag),
                            ))
                        .toList(),
                  ),
                ],
                if (story.people.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text('People:'),
                  Wrap(
                    spacing: 8,
                    children: story.people
                        .map((person) => Chip(
                              label: Text(person),
                            ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index >= story.photoUrls.length) return null;
                return widget.localStory != null
                    ? Image.file(
                        File(story.photoUrls[index]),
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        story.photoUrls[index],
                        fit: BoxFit.cover,
                      );
              },
              childCount: story.photoUrls.length,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _regenerateStory(Story story) async {
    setState(() => _isLoading = true);

    try {
      final imageProcessor = ref.read(localImageProcessorProvider);
      try {
        await imageProcessor.initialize();
      } catch (e) {
        throw Exception(
            'Failed to initialize AI models: $e\nPlease try again or contact support if the issue persists.');
      }

      final List<Map<String, dynamic>> imageAnalyses = [];
      for (final path in story.photoUrls) {
        try {
          final analysis = await imageProcessor.processImage(path);
          imageAnalyses.add(analysis.toJson());
        } catch (e) {
          throw Exception('Failed to analyze image: $e');
        }
      }

      final response = await ref
          .read(aiServiceProvider)
          .generateStoryElements(imageAnalyses);

      final regeneratedStory = story.copyWith(
        title: response.title,
        location: response.location,
        date: response.date,
        narrative: response.narrative,
        tags: response.tags,
        mood: response.mood,
        people: response.people,
        updatedAt: DateTime.now(),
      );

      // Generate video with the photo sequence
      await _generateVideo(regeneratedStory, response.photoSequence);

      if (mounted) {
        context.go('/story/${regeneratedStory.id}', extra: regeneratedStory);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to regenerate story: ${e.toString()}'),
            duration: const Duration(seconds: 5),
            action: SnackBarAction(
              label: 'Dismiss',
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
