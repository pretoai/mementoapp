import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/story_model.dart';
import '../../../data/repositories/story_repository.dart';
import '../../../data/repositories/user_repository.dart';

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

  @override
  Widget build(BuildContext context) {
    final userId = ref.watch(userRepositoryProvider).currentUser?.uid;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: widget.localStory != null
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
          actions: [
            if (story.userId == userId && widget.localStory == null)
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _editStory(story),
              ),
          ],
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
}
