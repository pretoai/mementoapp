import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/services/ai_service.dart';
import '../../../core/services/local_image_processor.dart';
import '../../../data/repositories/story_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../data/models/story_model.dart';
import 'processing_screen.dart';

class CreateStoryScreen extends ConsumerStatefulWidget {
  const CreateStoryScreen({super.key});

  @override
  ConsumerState<CreateStoryScreen> createState() => _CreateStoryScreenState();
}

class _CreateStoryScreenState extends ConsumerState<CreateStoryScreen> {
  final List<String> _selectedPhotoPaths = [];
  bool _isLoading = false;

  Future<void> _selectPhotos() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();

    if (images != null && images.isNotEmpty) {
      setState(() {
        _selectedPhotoPaths.addAll(
          images.map((image) => image.path).toList(),
        );
      });
    }
  }

  Future<void> _createStory() async {
    if (_selectedPhotoPaths.length < AppConstants.minPhotosPerStory) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select at least one photo',
          ),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Initialize image processor
      final imageProcessor = ref.read(localImageProcessorProvider);
      try {
        await imageProcessor.initialize();
      } catch (e) {
        throw Exception(
            'Failed to initialize AI models: $e\nPlease try again or contact support if the issue persists.');
      }

      // Process images and generate story
      final List<Map<String, dynamic>> imageAnalyses = [];
      for (final path in _selectedPhotoPaths) {
        try {
          final analysis = await imageProcessor.processImage(path);
          imageAnalyses.add(analysis.toJson());
        } catch (e) {
          throw Exception('Failed to analyze image: $e');
        }
      }

      // Generate story elements using the local analysis data
      final storyElements = await ref
          .read(aiServiceProvider)
          .generateStoryElements(imageAnalyses);

      // Create a local story object
      final story = Story(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: 'local',
        title: storyElements.title,
        location: storyElements.location,
        date: storyElements.date,
        photoUrls: _selectedPhotoPaths, // Use local file paths instead of URLs
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        narrative: storyElements.narrative,
        tags: storyElements.tags,
        mood: storyElements.mood,
        people: storyElements.people,
      );

      if (mounted) {
        // Navigate to story view with the local story data
        context.go('/story/${story.id}', extra: story);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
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

  void _removePhoto(int index) {
    setState(() {
      _selectedPhotoPaths.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const ProcessingScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Story'),
      ),
      body: Column(
        children: [
          Expanded(
            child: _selectedPhotoPaths.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.photo_library_outlined,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Select photos to create your story',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _selectPhotos,
                          icon: const Icon(Icons.add_photo_alternate),
                          label: const Text('Select Photos'),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: _selectedPhotoPaths.length,
                    itemBuilder: (context, index) {
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(
                            File(_selectedPhotoPaths[index]),
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: IconButton(
                              icon: const Icon(
                                Icons.remove_circle,
                                color: Colors.white,
                              ),
                              onPressed: () => _removePhoto(index),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
          if (_selectedPhotoPaths.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (_selectedPhotoPaths.length <
                      AppConstants.maxPhotosPerStory)
                    OutlinedButton.icon(
                      onPressed: _selectPhotos,
                      icon: const Icon(Icons.add_photo_alternate),
                      label: const Text('Add More Photos'),
                    ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _createStory,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Generate Story'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
