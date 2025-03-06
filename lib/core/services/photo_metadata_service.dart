// ignore_for_file: avoid_print

import 'dart:io';
import 'package:exif/exif.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as path;

class PhotoMetadata {
  final String fileName;
  final DateTime? dateTaken;
  final double? latitude;
  final double? longitude;
  final String? deviceMake;
  final String? deviceModel;
  final String? aperture;
  final String? shutterSpeed;
  final String? iso;
  final String? focalLength;
  final int width;
  final int height;
  final int fileSize;
  final String mimeType;

  PhotoMetadata({
    required this.fileName,
    this.dateTaken,
    this.latitude,
    this.longitude,
    this.deviceMake,
    this.deviceModel,
    this.aperture,
    this.shutterSpeed,
    this.iso,
    this.focalLength,
    required this.width,
    required this.height,
    required this.fileSize,
    required this.mimeType,
  });

  Map<String, dynamic> toJson() {
    return {
      'fileName': fileName,
      'dateTaken': dateTaken?.toIso8601String(),
      'location': latitude != null && longitude != null
          ? {'latitude': latitude, 'longitude': longitude}
          : null,
      'device': {
        'make': deviceMake,
        'model': deviceModel,
      },
      'camera': {
        'aperture': aperture,
        'shutterSpeed': shutterSpeed,
        'iso': iso,
        'focalLength': focalLength,
      },
      'dimensions': {
        'width': width,
        'height': height,
      },
      'fileSize': fileSize,
      'mimeType': mimeType,
    };
  }
}

class PhotoMetadataService {
  Future<PhotoMetadata> extractMetadata(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) {
      throw Exception('File does not exist: $filePath');
    }

    // Read basic file info
    final fileSize = await file.length();
    final fileName = path.basename(filePath);
    final mimeType = _getMimeType(fileName);

    // Read image dimensions
    final image = img.decodeImage(await file.readAsBytes());
    if (image == null) {
      throw Exception('Failed to decode image: $filePath');
    }

    // Read EXIF data
    final exifData = await readExifFromFile(file);
    
    // Extract GPS data
    final gps = _extractGpsData(exifData);
    
    // Extract date taken
    final dateTaken = _extractDateTaken(exifData);

    return PhotoMetadata(
      fileName: fileName,
      dateTaken: dateTaken,
      latitude: gps?['latitude'],
      longitude: gps?['longitude'],
      deviceMake: exifData['Image Make']?.printable,
      deviceModel: exifData['Image Model']?.printable,
      aperture: exifData['EXIF FNumber']?.printable,
      shutterSpeed: exifData['EXIF ExposureTime']?.printable,
      iso: exifData['EXIF ISOSpeedRatings']?.printable,
      focalLength: exifData['EXIF FocalLength']?.printable,
      width: image.width,
      height: image.height,
      fileSize: fileSize,
      mimeType: mimeType,
    );
  }

  String _getMimeType(String fileName) {
    final ext = path.extension(fileName).toLowerCase();
    switch (ext) {
      case '.jpg':
      case '.jpeg':
        return 'image/jpeg';
      case '.png':
        return 'image/png';
      case '.gif':
        return 'image/gif';
      case '.heic':
        return 'image/heic';
      default:
        return 'application/octet-stream';
    }
  }

  Map<String, double>? _extractGpsData(Map<String, IfdTag> exifData) {
    try {
      final latRef = exifData['GPS GPSLatitudeRef']?.printable;
      final latTag = exifData['GPS GPSLatitude'];
      final longRef = exifData['GPS GPSLongitudeRef']?.printable;
      final longTag = exifData['GPS GPSLongitude'];

      if (latRef != null && latTag != null && longRef != null && longTag != null) {
        final latRatios = latTag.values.toList();
        final longRatios = longTag.values.toList();
        
        if (latRatios.length >= 3 && longRatios.length >= 3) {
          final latValues = [
            (latRatios[0] as Ratio).toDouble(),
            (latRatios[1] as Ratio).toDouble(),
            (latRatios[2] as Ratio).toDouble(),
          ];
          final longValues = [
            (longRatios[0] as Ratio).toDouble(),
            (longRatios[1] as Ratio).toDouble(),
            (longRatios[2] as Ratio).toDouble(),
          ];
          
          final latitude = _convertDMSToDD(latValues, latRef == 'N');
          final longitude = _convertDMSToDD(longValues, longRef == 'E');
          return {'latitude': latitude, 'longitude': longitude};
        }
      }
    } catch (e) {
      print('Error extracting GPS data: $e');
    }
    return null;
  }

  double _convertDMSToDD(List<double> dms, bool positive) {
    final degrees = dms[0];
    final minutes = dms[1];
    final seconds = dms[2];
    var dd = degrees + minutes / 60 + seconds / 3600;
    return positive ? dd : -dd;
  }

  DateTime? _extractDateTaken(Map<String, IfdTag> exifData) {
    try {
      final dateString = exifData['EXIF DateTimeOriginal']?.printable;
      if (dateString != null) {
        // EXIF date format: 'YYYY:MM:DD HH:MM:SS'
        final parts = dateString.split(' ');
        final dateParts = parts[0].split(':');
        final timeParts = parts[1].split(':');
        
        return DateTime(
          int.parse(dateParts[0]),  // year
          int.parse(dateParts[1]),  // month
          int.parse(dateParts[2]),  // day
          int.parse(timeParts[0]),  // hour
          int.parse(timeParts[1]),  // minute
          int.parse(timeParts[2]),  // second
        );
      }
    } catch (e) {
      print('Error extracting date taken: $e');
    }
    return null;
  }
} 