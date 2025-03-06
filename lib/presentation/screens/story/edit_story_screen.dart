import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/story_model.dart';
import '../../../data/repositories/story_repository.dart';

class EditStoryScreen extends ConsumerStatefulWidget {
  final String storyId;

  const EditStoryScreen({
    super.key,
    required this.storyId,
  });

  @override
  ConsumerState<EditStoryScreen> createState() => _EditStoryScreenState();
}

class _EditStoryScreenState extends ConsumerState<EditStoryScreen> {
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _narrativeController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  bool _isPublic = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _narrativeController.dispose();
    super.dispose();
  }

  Future<void> _deleteStory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Story'),
        content: const Text('Are you sure you want to delete this story? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isLoading = true);
      try {
        await ref.read(storyRepositoryProvider).deleteStory(widget.storyId);
        if (mounted) {
          context.go('/home');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to delete story')),
          );
          setState(() => _isLoading = false);
        }
      }
    }
  }

  Future<void> _saveStory(Story story) async {
    if (_titleController.text.isEmpty || _locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final updatedStory = Story(
        id: story.id,
        userId: story.userId,
        title: _titleController.text,
        location: _locationController.text,
        date: _selectedDate,
        photoUrls: story.photoUrls,
        createdAt: story.createdAt,
        updatedAt: DateTime.now(),
        narrative: _narrativeController.text,
        tags: story.tags,
        mood: story.mood,
        people: story.people,
        isPublic: _isPublic,
        likes: story.likes,
        viewCount: story.viewCount,
      );

      await ref.read(storyRepositoryProvider).updateStory(updatedStory);

      if (mounted) {
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to update story')),
        );
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Story'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            color: Colors.red,
            onPressed: _isLoading ? null : _deleteStory,
          ),
        ],
      ),
      body: StreamBuilder<Story>(
        stream: ref.watch(storyRepositoryProvider).getStoryById(widget.storyId),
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

          final story = snapshot.data!;

          // Initialize controllers if not already set
          if (_titleController.text.isEmpty) {
            _titleController.text = story.title;
            _locationController.text = story.location;
            _narrativeController.text = story.narrative;
            _selectedDate = story.date;
            _isPublic = story.isPublic;
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  prefixIcon: Icon(Icons.title),
                ),
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  prefixIcon: Icon(Icons.location_on),
                ),
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text('Date'),
                subtitle: Text(
                  '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}',
                ),
                onTap: _isLoading
                    ? null
                    : () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime.now(),
                        );
                        if (date != null) {
                          setState(() => _selectedDate = date);
                        }
                      },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _narrativeController,
                decoration: const InputDecoration(
                  labelText: 'Narrative',
                  prefixIcon: Icon(Icons.edit),
                  alignLabelWithHint: true,
                ),
                maxLines: 5,
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Public'),
                subtitle: const Text('Make this story visible to others'),
                value: _isPublic,
                onChanged: _isLoading ? null : (value) => setState(() => _isPublic = value),
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: _isLoading ? null : () => _saveStory(story),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('Save Changes'),
              ),
            ],
          );
        },
      ),
    );
  }
} 