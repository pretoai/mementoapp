// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PhotoMetadata _$PhotoMetadataFromJson(Map<String, dynamic> json) {
  return _PhotoMetadata.fromJson(json);
}

/// @nodoc
mixin _$PhotoMetadata {
  String get photoId => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  List<String> get detectedObjects => throw _privateConstructorUsedError;
  List<String> get people => throw _privateConstructorUsedError;
  String get dominantMood => throw _privateConstructorUsedError;
  Map<String, double> get sceneAttributes => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  Map<String, double>? get weatherData => throw _privateConstructorUsedError;

  /// Serializes this PhotoMetadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PhotoMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PhotoMetadataCopyWith<PhotoMetadata> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PhotoMetadataCopyWith<$Res> {
  factory $PhotoMetadataCopyWith(
          PhotoMetadata value, $Res Function(PhotoMetadata) then) =
      _$PhotoMetadataCopyWithImpl<$Res, PhotoMetadata>;
  @useResult
  $Res call(
      {String photoId,
      DateTime timestamp,
      List<String> detectedObjects,
      List<String> people,
      String dominantMood,
      Map<String, double> sceneAttributes,
      String? location,
      double? latitude,
      double? longitude,
      Map<String, double>? weatherData});
}

/// @nodoc
class _$PhotoMetadataCopyWithImpl<$Res, $Val extends PhotoMetadata>
    implements $PhotoMetadataCopyWith<$Res> {
  _$PhotoMetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PhotoMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? photoId = null,
    Object? timestamp = null,
    Object? detectedObjects = null,
    Object? people = null,
    Object? dominantMood = null,
    Object? sceneAttributes = null,
    Object? location = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? weatherData = freezed,
  }) {
    return _then(_value.copyWith(
      photoId: null == photoId
          ? _value.photoId
          : photoId // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      detectedObjects: null == detectedObjects
          ? _value.detectedObjects
          : detectedObjects // ignore: cast_nullable_to_non_nullable
              as List<String>,
      people: null == people
          ? _value.people
          : people // ignore: cast_nullable_to_non_nullable
              as List<String>,
      dominantMood: null == dominantMood
          ? _value.dominantMood
          : dominantMood // ignore: cast_nullable_to_non_nullable
              as String,
      sceneAttributes: null == sceneAttributes
          ? _value.sceneAttributes
          : sceneAttributes // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      weatherData: freezed == weatherData
          ? _value.weatherData
          : weatherData // ignore: cast_nullable_to_non_nullable
              as Map<String, double>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PhotoMetadataImplCopyWith<$Res>
    implements $PhotoMetadataCopyWith<$Res> {
  factory _$$PhotoMetadataImplCopyWith(
          _$PhotoMetadataImpl value, $Res Function(_$PhotoMetadataImpl) then) =
      __$$PhotoMetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String photoId,
      DateTime timestamp,
      List<String> detectedObjects,
      List<String> people,
      String dominantMood,
      Map<String, double> sceneAttributes,
      String? location,
      double? latitude,
      double? longitude,
      Map<String, double>? weatherData});
}

/// @nodoc
class __$$PhotoMetadataImplCopyWithImpl<$Res>
    extends _$PhotoMetadataCopyWithImpl<$Res, _$PhotoMetadataImpl>
    implements _$$PhotoMetadataImplCopyWith<$Res> {
  __$$PhotoMetadataImplCopyWithImpl(
      _$PhotoMetadataImpl _value, $Res Function(_$PhotoMetadataImpl) _then)
      : super(_value, _then);

  /// Create a copy of PhotoMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? photoId = null,
    Object? timestamp = null,
    Object? detectedObjects = null,
    Object? people = null,
    Object? dominantMood = null,
    Object? sceneAttributes = null,
    Object? location = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? weatherData = freezed,
  }) {
    return _then(_$PhotoMetadataImpl(
      photoId: null == photoId
          ? _value.photoId
          : photoId // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      detectedObjects: null == detectedObjects
          ? _value._detectedObjects
          : detectedObjects // ignore: cast_nullable_to_non_nullable
              as List<String>,
      people: null == people
          ? _value._people
          : people // ignore: cast_nullable_to_non_nullable
              as List<String>,
      dominantMood: null == dominantMood
          ? _value.dominantMood
          : dominantMood // ignore: cast_nullable_to_non_nullable
              as String,
      sceneAttributes: null == sceneAttributes
          ? _value._sceneAttributes
          : sceneAttributes // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      weatherData: freezed == weatherData
          ? _value._weatherData
          : weatherData // ignore: cast_nullable_to_non_nullable
              as Map<String, double>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PhotoMetadataImpl implements _PhotoMetadata {
  const _$PhotoMetadataImpl(
      {required this.photoId,
      required this.timestamp,
      required final List<String> detectedObjects,
      required final List<String> people,
      required this.dominantMood,
      required final Map<String, double> sceneAttributes,
      this.location,
      this.latitude,
      this.longitude,
      final Map<String, double>? weatherData})
      : _detectedObjects = detectedObjects,
        _people = people,
        _sceneAttributes = sceneAttributes,
        _weatherData = weatherData;

  factory _$PhotoMetadataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PhotoMetadataImplFromJson(json);

  @override
  final String photoId;
  @override
  final DateTime timestamp;
  final List<String> _detectedObjects;
  @override
  List<String> get detectedObjects {
    if (_detectedObjects is EqualUnmodifiableListView) return _detectedObjects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_detectedObjects);
  }

  final List<String> _people;
  @override
  List<String> get people {
    if (_people is EqualUnmodifiableListView) return _people;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_people);
  }

  @override
  final String dominantMood;
  final Map<String, double> _sceneAttributes;
  @override
  Map<String, double> get sceneAttributes {
    if (_sceneAttributes is EqualUnmodifiableMapView) return _sceneAttributes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_sceneAttributes);
  }

  @override
  final String? location;
  @override
  final double? latitude;
  @override
  final double? longitude;
  final Map<String, double>? _weatherData;
  @override
  Map<String, double>? get weatherData {
    final value = _weatherData;
    if (value == null) return null;
    if (_weatherData is EqualUnmodifiableMapView) return _weatherData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'PhotoMetadata(photoId: $photoId, timestamp: $timestamp, detectedObjects: $detectedObjects, people: $people, dominantMood: $dominantMood, sceneAttributes: $sceneAttributes, location: $location, latitude: $latitude, longitude: $longitude, weatherData: $weatherData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PhotoMetadataImpl &&
            (identical(other.photoId, photoId) || other.photoId == photoId) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            const DeepCollectionEquality()
                .equals(other._detectedObjects, _detectedObjects) &&
            const DeepCollectionEquality().equals(other._people, _people) &&
            (identical(other.dominantMood, dominantMood) ||
                other.dominantMood == dominantMood) &&
            const DeepCollectionEquality()
                .equals(other._sceneAttributes, _sceneAttributes) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            const DeepCollectionEquality()
                .equals(other._weatherData, _weatherData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      photoId,
      timestamp,
      const DeepCollectionEquality().hash(_detectedObjects),
      const DeepCollectionEquality().hash(_people),
      dominantMood,
      const DeepCollectionEquality().hash(_sceneAttributes),
      location,
      latitude,
      longitude,
      const DeepCollectionEquality().hash(_weatherData));

  /// Create a copy of PhotoMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PhotoMetadataImplCopyWith<_$PhotoMetadataImpl> get copyWith =>
      __$$PhotoMetadataImplCopyWithImpl<_$PhotoMetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PhotoMetadataImplToJson(
      this,
    );
  }
}

abstract class _PhotoMetadata implements PhotoMetadata {
  const factory _PhotoMetadata(
      {required final String photoId,
      required final DateTime timestamp,
      required final List<String> detectedObjects,
      required final List<String> people,
      required final String dominantMood,
      required final Map<String, double> sceneAttributes,
      final String? location,
      final double? latitude,
      final double? longitude,
      final Map<String, double>? weatherData}) = _$PhotoMetadataImpl;

  factory _PhotoMetadata.fromJson(Map<String, dynamic> json) =
      _$PhotoMetadataImpl.fromJson;

  @override
  String get photoId;
  @override
  DateTime get timestamp;
  @override
  List<String> get detectedObjects;
  @override
  List<String> get people;
  @override
  String get dominantMood;
  @override
  Map<String, double> get sceneAttributes;
  @override
  String? get location;
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  Map<String, double>? get weatherData;

  /// Create a copy of PhotoMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PhotoMetadataImplCopyWith<_$PhotoMetadataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoryBatch _$StoryBatchFromJson(Map<String, dynamic> json) {
  return _StoryBatch.fromJson(json);
}

/// @nodoc
mixin _$StoryBatch {
  String get batchId => throw _privateConstructorUsedError;
  List<PhotoMetadata> get photos => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  bool get isProcessed => throw _privateConstructorUsedError;
  String? get generatedStory => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this StoryBatch to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoryBatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoryBatchCopyWith<StoryBatch> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoryBatchCopyWith<$Res> {
  factory $StoryBatchCopyWith(
          StoryBatch value, $Res Function(StoryBatch) then) =
      _$StoryBatchCopyWithImpl<$Res, StoryBatch>;
  @useResult
  $Res call(
      {String batchId,
      List<PhotoMetadata> photos,
      DateTime createdAt,
      String userId,
      bool isProcessed,
      String? generatedStory,
      String? error});
}

/// @nodoc
class _$StoryBatchCopyWithImpl<$Res, $Val extends StoryBatch>
    implements $StoryBatchCopyWith<$Res> {
  _$StoryBatchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoryBatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batchId = null,
    Object? photos = null,
    Object? createdAt = null,
    Object? userId = null,
    Object? isProcessed = null,
    Object? generatedStory = freezed,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      batchId: null == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String,
      photos: null == photos
          ? _value.photos
          : photos // ignore: cast_nullable_to_non_nullable
              as List<PhotoMetadata>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      isProcessed: null == isProcessed
          ? _value.isProcessed
          : isProcessed // ignore: cast_nullable_to_non_nullable
              as bool,
      generatedStory: freezed == generatedStory
          ? _value.generatedStory
          : generatedStory // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StoryBatchImplCopyWith<$Res>
    implements $StoryBatchCopyWith<$Res> {
  factory _$$StoryBatchImplCopyWith(
          _$StoryBatchImpl value, $Res Function(_$StoryBatchImpl) then) =
      __$$StoryBatchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String batchId,
      List<PhotoMetadata> photos,
      DateTime createdAt,
      String userId,
      bool isProcessed,
      String? generatedStory,
      String? error});
}

/// @nodoc
class __$$StoryBatchImplCopyWithImpl<$Res>
    extends _$StoryBatchCopyWithImpl<$Res, _$StoryBatchImpl>
    implements _$$StoryBatchImplCopyWith<$Res> {
  __$$StoryBatchImplCopyWithImpl(
      _$StoryBatchImpl _value, $Res Function(_$StoryBatchImpl) _then)
      : super(_value, _then);

  /// Create a copy of StoryBatch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? batchId = null,
    Object? photos = null,
    Object? createdAt = null,
    Object? userId = null,
    Object? isProcessed = null,
    Object? generatedStory = freezed,
    Object? error = freezed,
  }) {
    return _then(_$StoryBatchImpl(
      batchId: null == batchId
          ? _value.batchId
          : batchId // ignore: cast_nullable_to_non_nullable
              as String,
      photos: null == photos
          ? _value._photos
          : photos // ignore: cast_nullable_to_non_nullable
              as List<PhotoMetadata>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      isProcessed: null == isProcessed
          ? _value.isProcessed
          : isProcessed // ignore: cast_nullable_to_non_nullable
              as bool,
      generatedStory: freezed == generatedStory
          ? _value.generatedStory
          : generatedStory // ignore: cast_nullable_to_non_nullable
              as String?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StoryBatchImpl implements _StoryBatch {
  const _$StoryBatchImpl(
      {required this.batchId,
      required final List<PhotoMetadata> photos,
      required this.createdAt,
      required this.userId,
      this.isProcessed = false,
      this.generatedStory,
      this.error})
      : _photos = photos;

  factory _$StoryBatchImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoryBatchImplFromJson(json);

  @override
  final String batchId;
  final List<PhotoMetadata> _photos;
  @override
  List<PhotoMetadata> get photos {
    if (_photos is EqualUnmodifiableListView) return _photos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_photos);
  }

  @override
  final DateTime createdAt;
  @override
  final String userId;
  @override
  @JsonKey()
  final bool isProcessed;
  @override
  final String? generatedStory;
  @override
  final String? error;

  @override
  String toString() {
    return 'StoryBatch(batchId: $batchId, photos: $photos, createdAt: $createdAt, userId: $userId, isProcessed: $isProcessed, generatedStory: $generatedStory, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoryBatchImpl &&
            (identical(other.batchId, batchId) || other.batchId == batchId) &&
            const DeepCollectionEquality().equals(other._photos, _photos) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.isProcessed, isProcessed) ||
                other.isProcessed == isProcessed) &&
            (identical(other.generatedStory, generatedStory) ||
                other.generatedStory == generatedStory) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      batchId,
      const DeepCollectionEquality().hash(_photos),
      createdAt,
      userId,
      isProcessed,
      generatedStory,
      error);

  /// Create a copy of StoryBatch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoryBatchImplCopyWith<_$StoryBatchImpl> get copyWith =>
      __$$StoryBatchImplCopyWithImpl<_$StoryBatchImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoryBatchImplToJson(
      this,
    );
  }
}

abstract class _StoryBatch implements StoryBatch {
  const factory _StoryBatch(
      {required final String batchId,
      required final List<PhotoMetadata> photos,
      required final DateTime createdAt,
      required final String userId,
      final bool isProcessed,
      final String? generatedStory,
      final String? error}) = _$StoryBatchImpl;

  factory _StoryBatch.fromJson(Map<String, dynamic> json) =
      _$StoryBatchImpl.fromJson;

  @override
  String get batchId;
  @override
  List<PhotoMetadata> get photos;
  @override
  DateTime get createdAt;
  @override
  String get userId;
  @override
  bool get isProcessed;
  @override
  String? get generatedStory;
  @override
  String? get error;

  /// Create a copy of StoryBatch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoryBatchImplCopyWith<_$StoryBatchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
