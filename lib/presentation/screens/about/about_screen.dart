import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Memento'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/icons/app_icon.png'),
          ),
          const SizedBox(height: 16),
          Text(
            'Memento',
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Version 1.0.0',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Text(
            'About',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Memento is an AI-powered storytelling app that helps you create '
            'beautiful narratives from your photos. Our advanced AI technology '
            'analyzes your images to generate engaging stories, making it easier '
            'than ever to preserve and share your memories.',
          ),
          const SizedBox(height: 32),
          Text(
            'Features',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          const ListTile(
            leading: Icon(Icons.auto_awesome),
            title: Text('AI-Powered Stories'),
            subtitle: Text('Automatically generate narratives from your photos'),
          ),
          const ListTile(
            leading: Icon(Icons.cloud_done),
            title: Text('Secure Cloud Storage'),
            subtitle: Text('Your memories are safely stored and encrypted'),
          ),
          const ListTile(
            leading: Icon(Icons.share),
            title: Text('Easy Sharing'),
            subtitle: Text('Share your stories with friends and family'),
          ),
          const ListTile(
            leading: Icon(Icons.style),
            title: Text('Beautiful Design'),
            subtitle: Text('Modern and intuitive user interface'),
          ),
          const SizedBox(height: 32),
          Text(
            'Connect With Us',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Visit Our Website'),
            onTap: () => _launchUrl('https://memento.app'),
          ),
          ListTile(
            leading: const Icon(Icons.mail),
            title: const Text('Contact Us'),
            onTap: () => _launchUrl('mailto:contact@memento.app'),
          ),
          const SizedBox(height: 32),
          const Text(
            '© 2024 Memento. All rights reserved.',
            style: TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
} 