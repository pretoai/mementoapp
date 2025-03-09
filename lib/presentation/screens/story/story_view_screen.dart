import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter/return_code.dart';
import 'package:path_provider/path_provider.dart';
import '../../../data/models/story_model.dart';
import '../../../data/repositories/story_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../core/services/local_image_processor.dart';
import '../../../core/services/ai_service.dart';
import '../../widgets/video_generation_overlay.dart';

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
  bool _isGeneratingVideo = false;
  double _videoProgress = 0.0;
  String _videoStatus = '';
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
    setState(() {
      _isGeneratingVideo = true;
      _videoProgress = 0.0;
      _videoStatus = 'Preparing video generation...';
    });

    try {
      final tempDir = await getTemporaryDirectory();
      final outputPath = '${tempDir.path}/story_video.mp4';

      // Create FFmpeg command for video generation
      String command = '-y '; // Overwrite output file if exists

      // Calculate total duration for progress tracking
      final totalDuration = sequence.fold<double>(
        0,
        (sum, item) => sum + item.duration,
      );

      // Add each photo with its duration and transition
      for (var i = 0; i < sequence.length; i++) {
        setState(() {
          _videoStatus = 'Processing photo ${i + 1} of ${sequence.length}';
        });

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

      setState(() {
        _videoStatus = 'Generating video...';
      });

      // Execute FFmpeg command with progress tracking
      await FFmpegKit.executeAsync(
        command,
        (session) async {
          final returnCode = await session.getReturnCode();
          if (ReturnCode.isSuccess(returnCode)) {
            if (mounted) {
              setState(() {
                _videoStatus = 'Finalizing video...';
                _videoProgress = 1.0;
              });
            }
          } else {
            throw Exception('FFmpeg process exited with code: $returnCode');
          }
        },
        (log) => print(log.getMessage()),
        (statistics) {
          if (mounted) {
            final time = statistics.getTime() / 1000.0; // Convert to seconds
            setState(() {
              _videoProgress = (time / totalDuration).clamp(0.0, 1.0);
            });
          }
        },
      );

      // Initialize video player
      if (mounted) {
        setState(() {
          _videoController = VideoPlayerController.file(File(outputPath))
            ..initialize().then((_) {
              setState(() {
                _videoController?.play();
              });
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
        setState(() {
          _isGeneratingVideo = false;
          _videoProgress = 0.0;
          _videoStatus = '';
        });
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
      body: Stack(
        children: [
          _isLoading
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
          if (_isGeneratingVideo)
            VideoGenerationOverlay(
              progress: _videoProgress,
              status: _videoStatus,
            ),
        ],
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
          backgroundColor: Colors.black.withOpacity(0.5),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            color: Colors.white,
            onPressed: () => context.pop(),
          ),
          actions: [
            if (widget.localStory != null) ...[
              Container(
                margin: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.refresh),
                  color: Colors.black87,
                  tooltip: 'Regenerate Story',
                  onPressed: () => _regenerateStory(story),
                ),
              ),
              Container(
                margin: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.movie_creation),
                  color: Colors.black87,
                  tooltip: 'Generate Video',
                  onPressed: () => _generateVideo(story, [
                    for (int i = 0; i < story.photoUrls.length; i++)
                      PhotoSequenceItem(
                        index: i,
                        duration: 3.0, // 3 seconds per photo
                        narrativeSegment: story.narrative,
                        transition: 'fade',
                      ),
                  ]),
                ),
              ),
            ],
            if (story.userId == userId && widget.localStory == null)
              Container(
                margin: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.edit),
                  color: Colors.black87,
                  onPressed: () => _editStory(story),
                ),
              ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                widget.localStory != null
                    ? Image.file(
                        File(story.photoUrls.first),
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        story.photoUrls.first,
                        fit: BoxFit.cover,
                      ),
                // Add a gradient overlay to ensure buttons are visible
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        Colors.black.withOpacity(0.7),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ],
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

      // Save the regenerated story locally
      await ref.read(storyRepositoryProvider).saveLocalStory(
            regeneratedStory,
            story.photoUrls,
          );

      // Generate video with the photo sequence
      await _generateVideo(regeneratedStory, response.photoSequence);

      // Sync text content to Firestore if user is logged in
      final userId = ref.read(userRepositoryProvider).currentUser?.uid;
      if (userId != null) {
        await ref.read(storyRepositoryProvider).syncStoryToFirestore(story.id);
      }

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
