// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MediaMetadata _$MediaMetadataFromJson(Map<String, dynamic> json) {
  return _MediaMetadata.fromJson(json);
}

/// @nodoc
mixin _$MediaMetadata {
// Location data
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  double? get altitude => throw _privateConstructorUsedError;
  String? get locationName => throw _privateConstructorUsedError;
  String? get country => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError; // Technical data
  DateTime get dateTaken => throw _privateConstructorUsedError;
  String? get deviceMake => throw _privateConstructorUsedError;
  String? get deviceModel =>
      throw _privateConstructorUsedError; // Photo-specific data
  double? get aperture => throw _privateConstructorUsedError; // f-number
  double? get shutterSpeed => throw _privateConstructorUsedError; // in seconds
  int? get iso => throw _privateConstructorUsedError;
  double? get focalLength => throw _privateConstructorUsedError; // in mm
  String? get lens => throw _privateConstructorUsedError;
  bool? get flash => throw _privateConstructorUsedError; // Video-specific data
  Duration? get duration => throw _privateConstructorUsedError;
  double? get fps => throw _privateConstructorUsedError;
  String? get codec => throw _privateConstructorUsedError;
  int? get bitrate => throw _privateConstructorUsedError; // in bits per second
// Common technical data
  int get width => throw _privateConstructorUsedError;
  int get height => throw _privateConstructorUsedError;
  String get mimeType => throw _privateConstructorUsedError;
  int get fileSize => throw _privateConstructorUsedError; // in bytes
// Weather data (can be fetched based on location and time)
  String? get weatherCondition => throw _privateConstructorUsedError;
  double? get temperature => throw _privateConstructorUsedError; // in Celsius
// Additional context
  Map<String, dynamic>? get additionalData =>
      throw _privateConstructorUsedError;

  /// Serializes this MediaMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MediaMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MediaMetadataCopyWith<MediaMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MediaMetadataCopyWith<$Res> {
  factory $MediaMetadataCopyWith(
          MediaMetadata value, $Res Function(MediaMetadata) then) =
      _$MediaMetadataCopyWithImpl<$Res, MediaMetadata>;
  @useResult
  $Res call(
      {double? latitude,
      double? longitude,
      double? altitude,
      String? locationName,
      String? country,
      String? city,
      DateTime dateTaken,
      String? deviceMake,
      String? deviceModel,
      double? aperture,
      double? shutterSpeed,
      int? iso,
      double? focalLength,
      String? lens,
      bool? flash,
      Duration? duration,
      double? fps,
      String? codec,
      int? bitrate,
      int width,
      int height,
      String mimeType,
      int fileSize,
      String? weatherCondition,
      double? temperature,
      Map<String, dynamic>? additionalData});
}

/// @nodoc
class _$MediaMetadataCopyWithImpl<$Res, $Val extends MediaMetadata>
    implements $MediaMetadataCopyWith<$Res> {
  _$MediaMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MediaMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? altitude = freezed,
    Object? locationName = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? dateTaken = null,
    Object? deviceMake = freezed,
    Object? deviceModel = freezed,
    Object? aperture = freezed,
    Object? shutterSpeed = freezed,
    Object? iso = freezed,
    Object? focalLength = freezed,
    Object? lens = freezed,
    Object? flash = freezed,
    Object? duration = freezed,
    Object? fps = freezed,
    Object? codec = freezed,
    Object? bitrate = freezed,
    Object? width = null,
    Object? height = null,
    Object? mimeType = null,
    Object? fileSize = null,
    Object? weatherCondition = freezed,
    Object? temperature = freezed,
    Object? additionalData = freezed,
  }) {
    return _then(_value.copyWith(
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      altitude: freezed == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      dateTaken: null == dateTaken
          ? _value.dateTaken
          : dateTaken // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deviceMake: freezed == deviceMake
          ? _value.deviceMake
          : deviceMake // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceModel: freezed == deviceModel
          ? _value.deviceModel
          : deviceModel // ignore: cast_nullable_to_non_nullable
              as String?,
      aperture: freezed == aperture
          ? _value.aperture
          : aperture // ignore: cast_nullable_to_non_nullable
              as double?,
      shutterSpeed: freezed == shutterSpeed
          ? _value.shutterSpeed
          : shutterSpeed // ignore: cast_nullable_to_non_nullable
              as double?,
      iso: freezed == iso
          ? _value.iso
          : iso // ignore: cast_nullable_to_non_nullable
              as int?,
      focalLength: freezed == focalLength
          ? _value.focalLength
          : focalLength // ignore: cast_nullable_to_non_nullable
              as double?,
      lens: freezed == lens
          ? _value.lens
          : lens // ignore: cast_nullable_to_non_nullable
              as String?,
      flash: freezed == flash
          ? _value.flash
          : flash // ignore: cast_nullable_to_non_nullable
              as bool?,
      duration: freezed == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration?,
      fps: freezed == fps
          ? _value.fps
          : fps // ignore: cast_nullable_to_non_nullable
              as double?,
      codec: freezed == codec
          ? _value.codec
          : codec // ignore: cast_nullable_to_non_nullable
              as String?,
      bitrate: freezed == bitrate
          ? _value.bitrate
          : bitrate // ignore: cast_nullable_to_non_nullable
              as int?,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      mimeType: null == mimeType
          ? _value.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      weatherCondition: freezed == weatherCondition
          ? _value.weatherCondition
          : weatherCondition // ignore: cast_nullable_to_non_nullable
              as String?,
      temperature: freezed == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as double?,
      additionalData: freezed == additionalData
          ? _value.additionalData
          : additionalData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MediaMetadataImplCopyWith<$Res>
    implements $MediaMetadataCopyWith<$Res> {
  factory _$$MediaMetadataImplCopyWith(
          _$MediaMetadataImpl value, $Res Function(_$MediaMetadataImpl) then) =
      __$$MediaMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? latitude,
      double? longitude,
      double? altitude,
      String? locationName,
      String? country,
      String? city,
      DateTime dateTaken,
      String? deviceMake,
      String? deviceModel,
      double? aperture,
      double? shutterSpeed,
      int? iso,
      double? focalLength,
      String? lens,
      bool? flash,
      Duration? duration,
      double? fps,
      String? codec,
      int? bitrate,
      int width,
      int height,
      String mimeType,
      int fileSize,
      String? weatherCondition,
      double? temperature,
      Map<String, dynamic>? additionalData});
}

/// @nodoc
class __$$MediaMetadataImplCopyWithImpl<$Res>
    extends _$MediaMetadataCopyWithImpl<$Res, _$MediaMetadataImpl>
    implements _$$MediaMetadataImplCopyWith<$Res> {
  __$$MediaMetadataImplCopyWithImpl(
      _$MediaMetadataImpl _value, $Res Function(_$MediaMetadataImpl) _then)
      : super(_value, _then);

  /// Create a copy of MediaMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? altitude = freezed,
    Object? locationName = freezed,
    Object? country = freezed,
    Object? city = freezed,
    Object? dateTaken = null,
    Object? deviceMake = freezed,
    Object? deviceModel = freezed,
    Object? aperture = freezed,
    Object? shutterSpeed = freezed,
    Object? iso = freezed,
    Object? focalLength = freezed,
    Object? lens = freezed,
    Object? flash = freezed,
    Object? duration = freezed,
    Object? fps = freezed,
    Object? codec = freezed,
    Object? bitrate = freezed,
    Object? width = null,
    Object? height = null,
    Object? mimeType = null,
    Object? fileSize = null,
    Object? weatherCondition = freezed,
    Object? temperature = freezed,
    Object? additionalData = freezed,
  }) {
    return _then(_$MediaMetadataImpl(
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      altitude: freezed == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      dateTaken: null == dateTaken
          ? _value.dateTaken
          : dateTaken // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deviceMake: freezed == deviceMake
          ? _value.deviceMake
          : deviceMake // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceModel: freezed == deviceModel
          ? _value.deviceModel
          : deviceModel // ignore: cast_nullable_to_non_nullable
              as String?,
      aperture: freezed == aperture
          ? _value.aperture
          : aperture // ignore: cast_nullable_to_non_nullable
              as double?,
      shutterSpeed: freezed == shutterSpeed
          ? _value.shutterSpeed
          : shutterSpeed // ignore: cast_nullable_to_non_nullable
              as double?,
      iso: freezed == iso
          ? _value.iso
          : iso // ignore: cast_nullable_to_non_nullable
              as int?,
      focalLength: freezed == focalLength
          ? _value.focalLength
          : focalLength // ignore: cast_nullable_to_non_nullable
              as double?,
      lens: freezed == lens
          ? _value.lens
          : lens // ignore: cast_nullable_to_non_nullable
              as String?,
      flash: freezed == flash
          ? _value.flash
          : flash // ignore: cast_nullable_to_non_nullable
              as bool?,
      duration: freezed == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as Duration?,
      fps: freezed == fps
          ? _value.fps
          : fps // ignore: cast_nullable_to_non_nullable
              as double?,
      codec: freezed == codec
          ? _value.codec
          : codec // ignore: cast_nullable_to_non_nullable
              as String?,
      bitrate: freezed == bitrate
          ? _value.bitrate
          : bitrate // ignore: cast_nullable_to_non_nullable
              as int?,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      mimeType: null == mimeType
          ? _value.mimeType
          : mimeType // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      weatherCondition: freezed == weatherCondition
          ? _value.weatherCondition
          : weatherCondition // ignore: cast_nullable_to_non_nullable
              as String?,
      temperature: freezed == temperature
          ? _value.temperature
          : temperature // ignore: cast_nullable_to_non_nullable
              as double?,
      additionalData: freezed == additionalData
          ? _value._additionalData
          : additionalData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MediaMetadataImpl
    with DiagnosticableTreeMixin
    implements _MediaMetadata {
  const _$MediaMetadataImpl(
      {this.latitude,
      this.longitude,
      this.altitude,
      this.locationName,
      this.country,
      this.city,
      required this.dateTaken,
      this.deviceMake,
      this.deviceModel,
      this.aperture,
      this.shutterSpeed,
      this.iso,
      this.focalLength,
      this.lens,
      this.flash,
      this.duration,
      this.fps,
      this.codec,
      this.bitrate,
      required this.width,
      required this.height,
      required this.mimeType,
      required this.fileSize,
      this.weatherCondition,
      this.temperature,
      final Map<String, dynamic>? additionalData})
      : _additionalData = additionalData;

  factory _$MediaMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MediaMetadataImplFromJson(json);

// Location data
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final double? altitude;
  @override
  final String? locationName;
  @override
  final String? country;
  @override
  final String? city;
// Technical data
  @override
  final DateTime dateTaken;
  @override
  final String? deviceMake;
  @override
  final String? deviceModel;
// Photo-specific data
  @override
  final double? aperture;
// f-number
  @override
  final double? shutterSpeed;
// in seconds
  @override
  final int? iso;
  @override
  final double? focalLength;
// in mm
  @override
  final String? lens;
  @override
  final bool? flash;
// Video-specific data
  @override
  final Duration? duration;
  @override
  final double? fps;
  @override
  final String? codec;
  @override
  final int? bitrate;
// in bits per second
// Common technical data
  @override
  final int width;
  @override
  final int height;
  @override
  final String mimeType;
  @override
  final int fileSize;
// in bytes
// Weather data (can be fetched based on location and time)
  @override
  final String? weatherCondition;
  @override
  final double? temperature;
// in Celsius
// Additional context
  final Map<String, dynamic>? _additionalData;
// in Celsius
// Additional context
  @override
  Map<String, dynamic>? get additionalData {
    final value = _additionalData;
    if (value == null) return null;
    if (_additionalData is EqualUnmodifiableMapView) return _additionalData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'MediaMetadata(latitude: $latitude, longitude: $longitude, altitude: $altitude, locationName: $locationName, country: $country, city: $city, dateTaken: $dateTaken, deviceMake: $deviceMake, deviceModel: $deviceModel, aperture: $aperture, shutterSpeed: $shutterSpeed, iso: $iso, focalLength: $focalLength, lens: $lens, flash: $flash, duration: $duration, fps: $fps, codec: $codec, bitrate: $bitrate, width: $width, height: $height, mimeType: $mimeType, fileSize: $fileSize, weatherCondition: $weatherCondition, temperature: $temperature, additionalData: $additionalData)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MediaMetadata'))
      ..add(DiagnosticsProperty('latitude', latitude))
      ..add(DiagnosticsProperty('longitude', longitude))
      ..add(DiagnosticsProperty('altitude', altitude))
      ..add(DiagnosticsProperty('locationName', locationName))
      ..add(DiagnosticsProperty('country', country))
      ..add(DiagnosticsProperty('city', city))
      ..add(DiagnosticsProperty('dateTaken', dateTaken))
      ..add(DiagnosticsProperty('deviceMake', deviceMake))
      ..add(DiagnosticsProperty('deviceModel', deviceModel))
      ..add(DiagnosticsProperty('aperture', aperture))
      ..add(DiagnosticsProperty('shutterSpeed', shutterSpeed))
      ..add(DiagnosticsProperty('iso', iso))
      ..add(DiagnosticsProperty('focalLength', focalLength))
      ..add(DiagnosticsProperty('lens', lens))
      ..add(DiagnosticsProperty('flash', flash))
      ..add(DiagnosticsProperty('duration', duration))
      ..add(DiagnosticsProperty('fps', fps))
      ..add(DiagnosticsProperty('codec', codec))
      ..add(DiagnosticsProperty('bitrate', bitrate))
      ..add(DiagnosticsProperty('width', width))
      ..add(DiagnosticsProperty('height', height))
      ..add(DiagnosticsProperty('mimeType', mimeType))
      ..add(DiagnosticsProperty('fileSize', fileSize))
      ..add(DiagnosticsProperty('weatherCondition', weatherCondition))
      ..add(DiagnosticsProperty('temperature', temperature))
      ..add(DiagnosticsProperty('additionalData', additionalData));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MediaMetadataImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.altitude, altitude) ||
                other.altitude == altitude) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.dateTaken, dateTaken) ||
                other.dateTaken == dateTaken) &&
            (identical(other.deviceMake, deviceMake) ||
                other.deviceMake == deviceMake) &&
            (identical(other.deviceModel, deviceModel) ||
                other.deviceModel == deviceModel) &&
            (identical(other.aperture, aperture) ||
                other.aperture == aperture) &&
            (identical(other.shutterSpeed, shutterSpeed) ||
                other.shutterSpeed == shutterSpeed) &&
            (identical(other.iso, iso) || other.iso == iso) &&
            (identical(other.focalLength, focalLength) ||
                other.focalLength == focalLength) &&
            (identical(other.lens, lens) || other.lens == lens) &&
            (identical(other.flash, flash) || other.flash == flash) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.fps, fps) || other.fps == fps) &&
            (identical(other.codec, codec) || other.codec == codec) &&
            (identical(other.bitrate, bitrate) || other.bitrate == bitrate) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.weatherCondition, weatherCondition) ||
                other.weatherCondition == weatherCondition) &&
            (identical(other.temperature, temperature) ||
                other.temperature == temperature) &&
            const DeepCollectionEquality()
                .equals(other._additionalData, _additionalData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        latitude,
        longitude,
        altitude,
        locationName,
        country,
        city,
        dateTaken,
        deviceMake,
        deviceModel,
        aperture,
        shutterSpeed,
        iso,
        focalLength,
        lens,
        flash,
        duration,
        fps,
        codec,
        bitrate,
        width,
        height,
        mimeType,
        fileSize,
        weatherCondition,
        temperature,
        const DeepCollectionEquality().hash(_additionalData)
      ]);

  /// Create a copy of MediaMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MediaMetadataImplCopyWith<_$MediaMetadataImpl> get copyWith =>
      __$$MediaMetadataImplCopyWithImpl<_$MediaMetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MediaMetadataImplToJson(
      this,
    );
  }
}

abstract class _MediaMetadata implements MediaMetadata {
  const factory _MediaMetadata(
      {final double? latitude,
      final double? longitude,
      final double? altitude,
      final String? locationName,
      final String? country,
      final String? city,
      required final DateTime dateTaken,
      final String? deviceMake,
      final String? deviceModel,
      final double? aperture,
      final double? shutterSpeed,
      final int? iso,
      final double? focalLength,
      final String? lens,
      final bool? flash,
      final Duration? duration,
      final double? fps,
      final String? codec,
      final int? bitrate,
      required final int width,
      required final int height,
      required final String mimeType,
      required final int fileSize,
      final String? weatherCondition,
      final double? temperature,
      final Map<String, dynamic>? additionalData}) = _$MediaMetadataImpl;

  factory _MediaMetadata.fromJson(Map<String, dynamic> json) =
      _$MediaMetadataImpl.fromJson;

// Location data
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  double? get altitude;
  @override
  String? get locationName;
  @override
  String? get country;
  @override
  String? get city; // Technical data
  @override
  DateTime get dateTaken;
  @override
  String? get deviceMake;
  @override
  String? get deviceModel; // Photo-specific data
  @override
  double? get aperture; // f-number
  @override
  double? get shutterSpeed; // in seconds
  @override
  int? get iso;
  @override
  double? get focalLength; // in mm
  @override
  String? get lens;
  @override
  bool? get flash; // Video-specific data
  @override
  Duration? get duration;
  @override
  double? get fps;
  @override
  String? get codec;
  @override
  int? get bitrate; // in bits per second
// Common technical data
  @override
  int get width;
  @override
  int get height;
  @override
  String get mimeType;
  @override
  int get fileSize; // in bytes
// Weather data (can be fetched based on location and time)
  @override
  String? get weatherCondition;
  @override
  double? get temperature; // in Celsius
// Additional context
  @override
  Map<String, dynamic>? get additionalData;

  /// Create a copy of MediaMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MediaMetadataImplCopyWith<_$MediaMetadataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
