class PhotoMetadata {
  final String fileName;
  final DateTime? dateTaken;
  final double? latitude;
  final double? longitude;
  final double? altitude;
  final String? deviceMake;
  final String? deviceModel;
  final String? aperture;
  final String? shutterSpeed;
  final String? iso;
  final String? focalLength;
  final String? flash;
  final String? whiteBalance;
  final int width;
  final int height;
  final int fileSize;
  final String mimeType;
  final String orientation;

  PhotoMetadata({
    required this.fileName,
    this.dateTaken,
    this.latitude,
    this.longitude,
    this.altitude,
    this.deviceMake,
    this.deviceModel,
    this.aperture,
    this.shutterSpeed,
    this.iso,
    this.focalLength,
    this.flash,
    this.whiteBalance,
    required this.width,
    required this.height,
    required this.fileSize,
    required this.mimeType,
    this.orientation = 'landscape',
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
    'camera_settings': {
      'aperture': aperture,
      'shutter_speed': shutterSpeed,
      'iso': iso,
      'focal_length': focalLength,
      'flash': flash,
      'white_balance': whiteBalance,
    },
    'file_info': {
      'size': fileSize,
      'format': mimeType.split('/').last,
      'compression': 'standard',
    },
  };

  factory PhotoMetadata.fromJson(Map<String, dynamic> json) {
    final basicInfo = json['basic_info'] as Map<String, dynamic>;
    final location = basicInfo['location'] as Map<String, dynamic>?;
    final device = basicInfo['device'] as Map<String, dynamic>;
    final cameraSettings = json['camera_settings'] as Map<String, dynamic>;
    final fileInfo = json['file_info'] as Map<String, dynamic>;

    return PhotoMetadata(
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
      aperture: cameraSettings['aperture'] as String?,
      shutterSpeed: cameraSettings['shutter_speed'] as String?,
      iso: cameraSettings['iso']?.toString(),
      focalLength: cameraSettings['focal_length'] as String?,
      flash: cameraSettings['flash'] as String?,
      whiteBalance: cameraSettings['white_balance'] as String?,
      fileSize: fileInfo['size'] as int,
      mimeType: 'image/${fileInfo['format']}',
    );
  }
} 