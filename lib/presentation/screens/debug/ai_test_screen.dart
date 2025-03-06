import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/services/ai_service.dart';

class AITestScreen extends ConsumerStatefulWidget {
  const AITestScreen({super.key});

  @override
  ConsumerState<AITestScreen> createState() => _AITestScreenState();
}

class _AITestScreenState extends ConsumerState<AITestScreen> {
  bool _isLoading = false;
  String _result = '';
  String _error = '';
  
  // Sample image URLs for testing
  final List<String> _sampleImageUrls = [
    'https://images.unsplash.com/photo-1499856871958-5b9627545d1a?w=800', // Paris
    'https://images.unsplash.com/photo-1542051841857-5f90071e7989?w=800', // Japan
  ];

  Future<void> _testAIWithSampleImages() async {
    setState(() {
      _isLoading = true;
      _result = '';
      _error = '';
    });

    try {
      final aiService = ref.read(aiServiceProvider);
      final storyElements = await aiService.extractStoryElements(_sampleImageUrls);
      
      setState(() {
        _result = '''
Story Elements Generated:
Title: ${storyElements.title}
Location: ${storyElements.location}
Date: ${storyElements.date}
People: ${storyElements.people.join(', ')}
Mood: ${storyElements.mood}
Tags: ${storyElements.tags.join(', ')}

Narrative:
${storyElements.narrative}
''';
      });
    } catch (e) {
      setState(() {
        _error = 'Error: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _testAIWithPickedImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image == null) return;

    setState(() {
      _isLoading = true;
      _result = '';
      _error = '';
    });

    try {
      // In a real implementation, you would upload this image first
      // For testing, we'll use a sample URL
      final aiService = ref.read(aiServiceProvider);
      final storyElements = await aiService.extractStoryElements([_sampleImageUrls.first]);
      
      setState(() {
        _result = '''
Story Elements Generated (from picked image):
Title: ${storyElements.title}
Location: ${storyElements.location}
Date: ${storyElements.date}
People: ${storyElements.people.join(', ')}
Mood: ${storyElements.mood}
Tags: ${storyElements.tags.join(', ')}

Narrative:
${storyElements.narrative}
''';
      });
    } catch (e) {
      setState(() {
        _error = 'Error: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Integration Test'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: _isLoading ? null : _testAIWithSampleImages,
              child: const Text('Test with Sample Images'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _testAIWithPickedImage,
              child: const Text('Test with Picked Image'),
            ),
            const SizedBox(height: 16),
            if (_isLoading)
              const Center(child: CircularProgressIndicator()),
            if (_error.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.red.shade100,
                child: Text(
                  _error,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            if (_result.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green.shade50,
                child: Text(_result),
              ),
          ],
        ),
      ),
    );
  }
} 