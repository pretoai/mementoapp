class VideoMetadata {
  final String fileName;
  final DateTime? dateTaken;
  final double? latitude;
  final double? longitude;
  final double? altitude;
  final String? deviceMake;
  final String? deviceModel;
  final int width;
  final int height;
  final int fileSize;
  final String mimeType;
  final String orientation;
  
  // Video-specific properties
  final Duration duration;
  final double frameRate;
  final String codec;
  final int bitrate;
  final bool hasAudio;
  final String? audioCodec;
  final int? audioBitrate;
  final int? audioChannels;
  final String? stabilization;
  final bool? hasHDR;

  VideoMetadata({
    required this.fileName,
    this.dateTaken,
    this.latitude,
    this.longitude,
    this.altitude,
    this.deviceMake,
    this.deviceModel,
    required this.width,
    required this.height,
    required this.fileSize,
    required this.mimeType,
    this.orientation = 'landscape',
    required this.duration,
    required this.frameRate,
    required this.codec,
    required this.bitrate,
    required this.hasAudio,
    this.audioCodec,
    this.audioBitrate,
    this.audioChannels,
    this.stabilization,
    this.hasHDR,
  });

  Map<String, dynamic> toJson() => {
    'basic_info': {
      'width': width,
      'height': height,
      'date_taken': dateTaken?.toIso8601String(),
      'location': latitude != null && longitude != null ? {
        'latitude': latitude,
        'longitude': longitude,
        'altitude': altitude,
      } : null,
      'device': {
        'make': deviceMake,
        'model': deviceModel,
      },
      'orientation': orientation,
    },
    'video_info': {
      'duration': duration.inMilliseconds,
      'frame_rate': frameRate,
      'codec': codec,
      'bitrate': bitrate,
      'hdr': hasHDR,
      'stabilization': stabilization,
    },
    'audio_info': hasAudio ? {
      'codec': audioCodec,
      'bitrate': audioBitrate,
      'channels': audioChannels,
    } : null,
    'file_info': {
      'size': fileSize,
      'format': mimeType.split('/').last,
    },
  };

  factory VideoMetadata.fromJson(Map<String, dynamic> json) {
    final basicInfo = json['basic_info'] as Map<String, dynamic>;
    final location = basicInfo['location'] as Map<String, dynamic>?;
    final device = basicInfo['device'] as Map<String, dynamic>;
    final videoInfo = json['video_info'] as Map<String, dynamic>;
    final audioInfo = json['audio_info'] as Map<String, dynamic>?;
    final fileInfo = json['file_info'] as Map<String, dynamic>;

    return VideoMetadata(
      fileName: json['id'] as String,
      width: basicInfo['width'] as int,
      height: basicInfo['height'] as int,
      dateTaken: DateTime.parse(basicInfo['date_taken'] as String),
      latitude: location?['latitude'] as double?,
      longitude: location?['longitude'] as double?,
      altitude: location?['altitude'] as double?,
      deviceMake: device['make'] as String?,
      deviceModel: device['model'] as String?,
      orientation: basicInfo['orientation'] as String,
      duration: Duration(milliseconds: videoInfo['duration'] as int),
      frameRate: videoInfo['frame_rate'] as double,
      codec: videoInfo['codec'] as String,
      bitrate: videoInfo['bitrate'] as int,
      hasHDR: videoInfo['hdr'] as bool?,
      stabilization: videoInfo['stabilization'] as String?,
      hasAudio: audioInfo != null,
      audioCodec: audioInfo?['codec'] as String?,
      audioBitrate: audioInfo?['bitrate'] as int?,
      audioChannels: audioInfo?['channels'] as int?,
      fileSize: fileInfo['size'] as int,
      mimeType: 'video/${fileInfo['format']}',
    );
  }

  String getQualityDescription() {
    final qualities = <String>[];
    
    // Resolution
    if (width >= 3840) {
      qualities.add('4K');
    } else if (width >= 1920) {
      qualities.add('Full HD');
    } else if (width >= 1280) {
      qualities.add('HD');
    }
    
    // Frame rate
    if (frameRate >= 60) {
      qualities.add('high frame rate');
    }
    
    // HDR
    if (hasHDR == true) {
      qualities.add('HDR');
    }
    
    // Stabilization
    if (stabilization != null) {
      qualities.add('stabilized');
    }
    
    return qualities.isNotEmpty 
      ? 'Recorded in ${qualities.join(", ")}'
      : 'Standard quality video';
  }

  String getDurationDescription() {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    
    if (minutes > 0) {
      return '$minutes minute${minutes > 1 ? "s" : ""} '
             '${seconds > 0 ? "and $seconds second${seconds > 1 ? "s" : ""}" : ""}';
    }
    return '$seconds second${seconds > 1 ? "s" : ""}';
  }
} 