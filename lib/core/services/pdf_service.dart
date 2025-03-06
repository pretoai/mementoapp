import 'dart:io';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../../data/models/story_model.dart';
import 'analytics_service.dart';

final pdfServiceProvider = Provider<PDFService>((ref) {
  return PDFService(ref.read(analyticsServiceProvider));
});

class PDFService {
  final AnalyticsService _analytics;
  static const String _locationIcon = '●'; // Using a bullet point instead of emoji

  PDFService(this._analytics);

  Future<File> exportStoryToPDF(Story story) async {
    try {
      final pdf = pw.Document();
      
      // Load custom fonts
      final playfairRegular = await rootBundle.load('assets/fonts/PlayfairDisplay-Regular.ttf');
      final playfairBold = await rootBundle.load('assets/fonts/PlayfairDisplay-Bold.ttf');
      final latoRegular = await rootBundle.load('assets/fonts/Lato-Regular.ttf');
      
      final ttfPlayfairRegular = pw.Font.ttf(playfairRegular);
      final ttfPlayfairBold = pw.Font.ttf(playfairBold);
      final ttfLato = pw.Font.ttf(latoRegular);

      // Download and validate images
      final images = await _downloadImages(story.photoUrls);
      if (images.isEmpty) {
        throw Exception('Failed to download any images for the story');
      }

      // Format date
      final formattedDate = DateFormat('MMMM d, y').format(story.date);

      // Add cover page
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (context) => pw.Stack(
            children: [
              pw.Positioned.fill(
                child: pw.Image(
                  pw.MemoryImage(images.first),
                  fit: pw.BoxFit.cover,
                ),
              ),
              pw.Positioned.fill(
                child: pw.Container(
                  decoration: const pw.BoxDecoration(
                    gradient: pw.LinearGradient(
                      begin: pw.Alignment.topCenter,
                      end: pw.Alignment.bottomCenter,
                      colors: [
                        PdfColor.fromInt(0x00000000),
                        PdfColor.fromInt(0xCC000000),
                      ],
                    ),
                  ),
                ),
              ),
              pw.Positioned(
                bottom: 40,
                left: 40,
                right: 40,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      story.title,
                      style: pw.TextStyle(
                        font: ttfPlayfairBold,
                        fontSize: 36,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    pw.Text(
                      '$_locationIcon ${story.location}',
                      style: pw.TextStyle(
                        font: ttfPlayfairRegular,
                        fontSize: 20,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.SizedBox(height: 5),
                    pw.Text(
                      formattedDate,
                      style: pw.TextStyle(
                        font: ttfLato,
                        fontSize: 16,
                        color: PdfColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

      // Add narrative page
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (context) => pw.Padding(
            padding: const pw.EdgeInsets.all(40),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'The Story',
                  style: pw.TextStyle(
                    font: ttfPlayfairBold,
                    fontSize: 24,
                  ),
                ),
                pw.SizedBox(height: 20),
                pw.Text(
                  story.narrative,
                  style: pw.TextStyle(
                    font: ttfLato,
                    fontSize: 12,
                    lineSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      // Add photo pages
      for (var i = 0; i < images.length; i++) {
        pdf.addPage(
          pw.Page(
            pageFormat: PdfPageFormat.a4,
            build: (context) => pw.Center(
              child: pw.Image(
                pw.MemoryImage(images[i]),
                fit: pw.BoxFit.contain,
              ),
            ),
          ),
        );
      }

      // Save the PDF with a more descriptive filename
      final output = await getTemporaryDirectory();
      final sanitizedTitle = story.title.replaceAll(RegExp(r'[^\w\s-]'), '').trim().replaceAll(RegExp(r'\s+'), '_');
      final file = File('${output.path}/${sanitizedTitle}_${story.id}.pdf');
      await file.writeAsBytes(await pdf.save());

      await _analytics.logFeatureUse('export_pdf');

      return file;
    } catch (e, stackTrace) {
      await _analytics.logError(
        errorCode: 'pdf_export_error',
        message: e.toString(),
        stackTrace: stackTrace.toString(),
      );
      rethrow;
    }
  }

  Future<List<Uint8List>> _downloadImages(List<String> urls) async {
    final images = <Uint8List>[];
    
    for (final url in urls) {
      try {
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          final bytes = response.bodyBytes;
          if (bytes.isNotEmpty) {
            images.add(bytes);
          } else {
            await _analytics.logError(
              errorCode: 'pdf_empty_image',
              message: 'Empty image data from URL: $url',
            );
          }
        } else {
          await _analytics.logError(
            errorCode: 'pdf_image_download_error',
            message: 'Failed to download image: $url (Status: ${response.statusCode})',
          );
        }
      } catch (e) {
        await _analytics.logError(
          errorCode: 'pdf_image_download_error',
          message: 'Error downloading image: $url - ${e.toString()}',
        );
      }
    }
    
    return images;
  }
} 