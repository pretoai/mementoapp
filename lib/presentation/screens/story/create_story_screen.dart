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

class CreateStoryScreen extends ConsumerStatefulWidget {
  const CreateStoryScreen({super.key});

  @override
  ConsumerState<CreateStoryScreen> createState() => _CreateStoryScreenState();
}

class _CreateStoryScreenState extends ConsumerState<CreateStoryScreen> {
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final List<String> _selectedPhotoPaths = [];
  bool _isLoading = false;
  DateTime _selectedDate = DateTime.now();
  String _narrative = '';
  List<String> _tags = [];
  String _mood = '';
  List<String> _people = [];
  String _loadingMessage = '';

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _selectPhotos() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();

    // ignore: unnecessary_null_comparison
    if (images != null && images.isNotEmpty) {
      setState(() {
        _selectedPhotoPaths.addAll(
          images.map((image) => image.path).toList(),
        );
      });

      // Extract story elements after selecting photos
      await _extractStoryElements();
    }
  }

  Future<void> _extractStoryElements() async {
    if (_selectedPhotoPaths.isEmpty) return;

    setState(() {
      _isLoading = true;
      _loadingMessage = 'Analyzing photos locally...';
    });

    try {
      final userId = ref.read(userRepositoryProvider).currentUser?.uid;
      if (userId == null) throw Exception('User not found');

      // Process images locally first
      final imageProcessor = ref.read(localImageProcessorProvider);
      final List<Map<String, dynamic>> imageAnalyses = [];

      for (final path in _selectedPhotoPaths) {
        final analysis = await imageProcessor.processImage(path);
        imageAnalyses.add(analysis.toJson());
      }

      setState(() {
        _loadingMessage = 'Generating story...';
      });

      // Generate story elements using the local analysis data
      final storyElements = await ref
          .read(aiServiceProvider)
          .generateStoryElements(imageAnalyses);

      setState(() {
        _titleController.text = storyElements.title;
        _locationController.text = storyElements.location;
        _selectedDate = storyElements.date;
        _narrative = storyElements.narrative;
        _tags = storyElements.tags;
        _mood = storyElements.mood;
        _people = storyElements.people;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text('Error extracting story elements: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _createStory() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a title')),
      );
      return;
    }

    if (_locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a location')),
      );
      return;
    }

    if (_selectedPhotoPaths.length < AppConstants.minPhotosPerStory) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select at least ${AppConstants.minPhotosPerStory} photos',
          ),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final userId = ref.read(userRepositoryProvider).currentUser?.uid;
      if (userId == null) throw Exception('User not found');

      // Upload photos
      final photoUrls = await ref.read(storyRepositoryProvider).uploadPhotos(
            userId,
            'temp_story_id',
            _selectedPhotoPaths,
          );

      // Create the story with all extracted elements
      final story = await ref.read(storyRepositoryProvider).createStory(
            userId: userId,
            title: _titleController.text,
            location: _locationController.text,
            date: _selectedDate,
            photoUrls: photoUrls,
            narrative: _narrative,
            tags: _tags,
            mood: _mood,
            people: _people,
          );

      if (mounted) {
        context.go('/story/${story.id}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canProceed =
        _selectedPhotoPaths.length >= AppConstants.minPhotosPerStory &&
            _titleController.text.isNotEmpty &&
            _locationController.text.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Story'),
      ),
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Processing your story...'),
                  SizedBox(height: 8),
                  Text(
                    'This may take a few moments',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Story Title',
                      prefixIcon: Icon(Icons.title),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _locationController,
                    decoration: const InputDecoration(
                      labelText: 'Location',
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: const Text('Date'),
                    subtitle: Text(
                      '${_selectedDate.year}-${_selectedDate.month}-${_selectedDate.day}',
                    ),
                    onTap: _selectDate,
                  ),
                  if (_narrative.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Story',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(_narrative),
                  ],
                  if (_tags.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Tags',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children:
                          _tags.map((tag) => Chip(label: Text(tag))).toList(),
                    ),
                  ],
                  if (_people.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      'People',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: _people
                          .map((person) => Chip(label: Text(person)))
                          .toList(),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    'Photos (${_selectedPhotoPaths.length}/${AppConstants.maxPhotosPerStory})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (_selectedPhotoPaths.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Column(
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
                          ],
                        ),
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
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
                  const SizedBox(height: 16),
                  if (_selectedPhotoPaths.length <
                      AppConstants.maxPhotosPerStory)
                    ElevatedButton.icon(
                      onPressed: _selectPhotos,
                      icon: const Icon(Icons.add_photo_alternate),
                      label: const Text('Add Photos'),
                    ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: canProceed ? _createStory : null,
                    child: const Text('Create Story'),
                  ),
                ],
              ),
            ),
    );
  }

  void _removePhoto(int index) {
    setState(() {
      _selectedPhotoPaths.removeAt(index);
    });
  }
}
