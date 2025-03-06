import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  Future<void> _launchEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'support@memento.app',
      queryParameters: {
        'subject': 'Memento App Support',
      },
    );

    if (!await launchUrl(emailLaunchUri)) {
      throw Exception('Could not launch email');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Frequently Asked Questions',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ExpansionTile(
            title: const Text('How do I create a story?'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'To create a story:\n'
                  '1. Tap the + button in the bottom navigation bar\n'
                  '2. Select photos from your gallery\n'
                  '3. Our AI will analyze your photos and suggest a narrative\n'
                  '4. Edit the story details if needed\n'
                  '5. Tap Create Story to save',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('How are my photos stored?'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Your photos are securely stored in the cloud using Firebase Storage. '
                  'They are encrypted in transit and at rest. Only you can access your photos '
                  'through your account.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('Can I edit a story after creating it?'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Yes, you can edit your stories at any time. Simply open the story '
                  'and tap the edit button to modify the title, location, narrative, '
                  'or other details.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: const Text('How do I delete a story?'),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'To delete a story:\n'
                  '1. Open the story you want to delete\n'
                  '2. Tap the menu icon (three dots) in the top right\n'
                  '3. Select Delete\n'
                  '4. Confirm the deletion\n\n'
                  'Note: This action cannot be undone.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            'Need More Help?',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.email_outlined),
            title: const Text('Contact Support'),
            subtitle: const Text('Get help via email'),
            onTap: _launchEmail,
          ),
          const SizedBox(height: 32),
          const Center(
            child: Text(
              'App Version 1.0.0',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
} 