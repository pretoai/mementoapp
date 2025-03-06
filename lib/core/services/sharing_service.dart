import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/story_model.dart';
import 'analytics_service.dart';
import 'pdf_service.dart';

final sharingServiceProvider = Provider<SharingService>((ref) {
  return SharingService(
    ref.read(analyticsServiceProvider),
    ref.read(pdfServiceProvider),
  );
});

class SharingService {
  final AnalyticsService _analytics;
  final PDFService _pdfService;

  SharingService(this._analytics, this._pdfService);

  Future<ShareResult> shareStory(Story story) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final photoFile = await _downloadFirstPhoto(story.photoUrls.first, tempDir);

      final text = '''
${story.title}
📍 ${story.location}
${story.date.toString().split(' ')[0]}

${story.narrative}

#Memento #Memories''';

      final result = await Share.shareXFiles(
        [XFile(photoFile.path)],
        text: text,
        subject: story.title,
      );

      await _analytics.logFeatureUse('share_story');
      await photoFile.delete();

      return result;
    } catch (e) {
      await _analytics.logError(
        errorCode: 'share_story_error',
        message: e.toString(),
      );
      rethrow;
    }
  }

  Future<void> shareStoryByEmail(Story story) async {
    try {
      final emailUrl = Uri(
        scheme: 'mailto',
        query: 'subject=${Uri.encodeComponent(story.title)}'
            '&body=${Uri.encodeComponent('Check out my story on Memento: '
                'https://memento.app/stories/${story.id}')}',
      );

      if (await canLaunchUrl(emailUrl)) {
        await launchUrl(emailUrl, mode: LaunchMode.externalApplication);
        await _analytics.logFeatureUse('share_story_email');
      }
    } catch (e) {
      await _analytics.logError(
        errorCode: 'share_story_email_error',
        message: e.toString(),
      );
      rethrow;
    }
  }

  Future<File> exportStoryAsPDF(Story story) async {
    try {
      final pdfFile = await _pdfService.exportStoryToPDF(story);
      await _analytics.logFeatureUse('export_story_pdf');
      return pdfFile;
    } catch (e) {
      await _analytics.logError(
        errorCode: 'export_story_pdf_error',
        message: e.toString(),
      );
      rethrow;
    }
  }

  Future<File> _downloadFirstPhoto(String url, Directory tempDir) async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode != 200) {
      throw Exception('Failed to download photo');
    }

    final photoFile = File('${tempDir.path}/share_photo.jpg');
    await photoFile.writeAsBytes(response.bodyBytes);
    return photoFile;
  }
} 