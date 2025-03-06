import 'package:flutter/material.dart';

class ProcessingScreen extends StatelessWidget {
  final String message;
  
  const ProcessingScreen({
    super.key,
    this.message = 'Creating your story...',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CircularProgressIndicator(
                strokeWidth: 8,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              message,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const LinearProgressIndicator(),
            const SizedBox(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  _ProcessingStep(
                    icon: Icons.photo_library,
                    label: 'Analyzing photos...',
                  ),
                  SizedBox(height: 16),
                  _ProcessingStep(
                    icon: Icons.auto_awesome,
                    label: 'Generating narrative...',
                  ),
                  SizedBox(height: 16),
                  _ProcessingStep(
                    icon: Icons.location_on,
                    label: 'Identifying locations...',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProcessingStep extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ProcessingStep({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ],
    );
  }
} 