import '../models/photo_metadata.dart';
import 'time_utils.dart';
import 'location_utils.dart';

class PhotoAnalysisUtils {
  static List<List<PhotoMetadata>> clusterPhotos(List<PhotoMetadata> photos) {
    if (photos.isEmpty) return [];
    
    final clusters = <List<PhotoMetadata>>[];
    var currentCluster = <PhotoMetadata>[photos.first];
    
    for (var i = 1; i < photos.length; i++) {
      final current = photos[i];
      final previous = photos[i - 1];
      
      final bool isTimeClose = _isTimeClose(current.dateTaken!, previous.dateTaken!);
      final bool isLocationClose = _isLocationClose(current, previous);
      
      if (isTimeClose && isLocationClose) {
        currentCluster.add(current);
      } else {
        clusters.add(List.from(currentCluster));
        currentCluster = [current];
      }
    }
    
    clusters.add(currentCluster);
    return clusters;
  }

  static bool _isTimeClose(DateTime time1, DateTime time2) {
    return time1.difference(time2).inMinutes.abs() <= 30;
  }

  static bool _isLocationClose(PhotoMetadata photo1, PhotoMetadata photo2) {
    if (photo1.latitude == null || photo1.longitude == null ||
        photo2.latitude == null || photo2.longitude == null) {
      return true;
    }
    
    return LocationUtils.isNearby(
      photo1.latitude!,
      photo1.longitude!,
      photo2.latitude!,
      photo2.longitude!,
    );
  }

  static String? detectActivity(PhotoMetadata photo) {
    if (photo.dateTaken == null) return null;

    final timeOfDay = TimeUtils.getTimeOfDay(photo.dateTaken!);
    TimeUtils.getPhotographyCondition(photo.dateTaken!);

    if (TimeUtils.isGoldenHour(photo.dateTaken!)) {
      return 'capturing the golden hour';
    }

    if (TimeUtils.isBlueHour(photo.dateTaken!)) {
      return 'shooting in the blue hour';
    }

    switch (timeOfDay) {
      case 'morning':
        return 'starting your day early';
      case 'afternoon':
        return 'exploring during peak hours';
      case 'evening':
        return 'enjoying the evening atmosphere';
      case 'night':
        return 'experiencing the nightlife';
      default:
        return null;
    }
  }

  static String analyzeTechnique(List<PhotoMetadata> photos) {
    if (photos.isEmpty) return '';

    final photo = photos.first;
    final buffer = StringBuffer();

    // Analyze aperture for depth of field
    if (photo.aperture != null) {
      final fNumber = double.tryParse(photo.aperture!.replaceAll('f/', ''));
      if (fNumber != null) {
        if (fNumber < 2.8) {
          buffer.write('You used a very wide aperture for a beautifully shallow depth of field. ');
        } else if (fNumber > 8) {
          buffer.write('You chose a small aperture to keep everything in sharp focus. ');
        }
      }
    }

    // Analyze shutter speed
    if (photo.shutterSpeed != null) {
      final speed = _parseShutterSpeed(photo.shutterSpeed!);
      if (speed < 1/60) {
        buffer.write('The fast shutter speed froze the action perfectly. ');
      } else if (speed > 1/30) {
        buffer.write('The slower shutter speed created a sense of motion. ');
      }
    }

    // Analyze ISO for lighting conditions
    if (photo.iso != null) {
      final isoValue = int.tryParse(photo.iso!);
      if (isoValue != null) {
        if (isoValue > 1600) {
          buffer.write('You adapted to the low light conditions well. ');
        } else if (isoValue < 400) {
          buffer.write('The excellent lighting conditions allowed for crisp, clean shots. ');
        }
      }
    }

    return buffer.toString().trim();
  }

  static double _parseShutterSpeed(String shutterSpeed) {
    try {
      if (shutterSpeed.contains('/')) {
        final parts = shutterSpeed.split('/');
        return double.parse(parts[0]) / double.parse(parts[1]);
      }
      return double.parse(shutterSpeed);
    } catch (e) {
      return 0.0;
    }
  }
} 