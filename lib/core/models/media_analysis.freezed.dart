// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_analysis.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MediaAnalysis _$MediaAnalysisFromJson(Map<String, dynamic> json) {
  return _MediaAnalysis.fromJson(json);
}

/// @nodoc
mixin _$MediaAnalysis {
// Scene analysis
  String get sceneType =>
      throw _privateConstructorUsedError; // e.g., "beach", "city", "mountain"
  List<String> get tags =>
      throw _privateConstructorUsedError; // e.g., ["sunset", "ocean", "palm trees"]
  List<DetectedObject> get objects => throw _privateConstructorUsedError;
  List<DetectedFace> get faces =>
      throw _privateConstructorUsedError; // Technical analysis
  double get compositionScore =>
      throw _privateConstructorUsedError; // 0-1 score for rule of thirds, etc.
  double get exposureScore =>
      throw _privateConstructorUsedError; // 0-1 score for proper exposure
  double get sharpnessScore =>
      throw _privateConstructorUsedError; // 0-1 score for focus/sharpness
  String get lightingCondition =>
      throw _privateConstructorUsedError; // e.g., "golden hour", "harsh midday"
// Emotional/contextual analysis
  String get dominantMood =>
      throw _privateConstructorUsedError; // e.g., "peaceful", "energetic"
  double get actionLevel =>
      throw _privateConstructorUsedError; // 0-1 score for amount of motion/action
  bool get isSignificantMoment =>
      throw _privateConstructorUsedError; // true for key moments in the timeline
// Video-specific analysis
  List<String>? get audioTypes =>
      throw _privateConstructorUsedError; // e.g., ["speech", "music", "ambient"]
  List<String>? get detectedActions =>
      throw _privateConstructorUsedError; // e.g., ["walking", "swimming"]
  List<TimelineMarker>? get keyMoments =>
      throw _privateConstructorUsedError; // significant moments in the video
// Additional analysis data
  Map<String, dynamic>? get additionalData =>
      throw _privateConstructorUsedError;

  /// Serializes this MediaAnalysis to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MediaAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MediaAnalysisCopyWith<MediaAnalysis> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MediaAnalysisCopyWith<$Res> {
  factory $MediaAnalysisCopyWith(
          MediaAnalysis value, $Res Function(MediaAnalysis) then) =
      _$MediaAnalysisCopyWithImpl<$Res, MediaAnalysis>;
  @useResult
  $Res call(
      {String sceneType,
      List<String> tags,
      List<DetectedObject> objects,
      List<DetectedFace> faces,
      double compositionScore,
      double exposureScore,
      double sharpnessScore,
      String lightingCondition,
      String dominantMood,
      double actionLevel,
      bool isSignificantMoment,
      List<String>? audioTypes,
      List<String>? detectedActions,
      List<TimelineMarker>? keyMoments,
      Map<String, dynamic>? additionalData});
}

/// @nodoc
class _$MediaAnalysisCopyWithImpl<$Res, $Val extends MediaAnalysis>
    implements $MediaAnalysisCopyWith<$Res> {
  _$MediaAnalysisCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MediaAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sceneType = null,
    Object? tags = null,
    Object? objects = null,
    Object? faces = null,
    Object? compositionScore = null,
    Object? exposureScore = null,
    Object? sharpnessScore = null,
    Object? lightingCondition = null,
    Object? dominantMood = null,
    Object? actionLevel = null,
    Object? isSignificantMoment = null,
    Object? audioTypes = freezed,
    Object? detectedActions = freezed,
    Object? keyMoments = freezed,
    Object? additionalData = freezed,
  }) {
    return _then(_value.copyWith(
      sceneType: null == sceneType
          ? _value.sceneType
          : sceneType // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      objects: null == objects
          ? _value.objects
          : objects // ignore: cast_nullable_to_non_nullable
              as List<DetectedObject>,
      faces: null == faces
          ? _value.faces
          : faces // ignore: cast_nullable_to_non_nullable
              as List<DetectedFace>,
      compositionScore: null == compositionScore
          ? _value.compositionScore
          : compositionScore // ignore: cast_nullable_to_non_nullable
              as double,
      exposureScore: null == exposureScore
          ? _value.exposureScore
          : exposureScore // ignore: cast_nullable_to_non_nullable
              as double,
      sharpnessScore: null == sharpnessScore
          ? _value.sharpnessScore
          : sharpnessScore // ignore: cast_nullable_to_non_nullable
              as double,
      lightingCondition: null == lightingCondition
          ? _value.lightingCondition
          : lightingCondition // ignore: cast_nullable_to_non_nullable
              as String,
      dominantMood: null == dominantMood
          ? _value.dominantMood
          : dominantMood // ignore: cast_nullable_to_non_nullable
              as String,
      actionLevel: null == actionLevel
          ? _value.actionLevel
          : actionLevel // ignore: cast_nullable_to_non_nullable
              as double,
      isSignificantMoment: null == isSignificantMoment
          ? _value.isSignificantMoment
          : isSignificantMoment // ignore: cast_nullable_to_non_nullable
              as bool,
      audioTypes: freezed == audioTypes
          ? _value.audioTypes
          : audioTypes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      detectedActions: freezed == detectedActions
          ? _value.detectedActions
          : detectedActions // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      keyMoments: freezed == keyMoments
          ? _value.keyMoments
          : keyMoments // ignore: cast_nullable_to_non_nullable
              as List<TimelineMarker>?,
      additionalData: freezed == additionalData
          ? _value.additionalData
          : additionalData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MediaAnalysisImplCopyWith<$Res>
    implements $MediaAnalysisCopyWith<$Res> {
  factory _$$MediaAnalysisImplCopyWith(
          _$MediaAnalysisImpl value, $Res Function(_$MediaAnalysisImpl) then) =
      __$$MediaAnalysisImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String sceneType,
      List<String> tags,
      List<DetectedObject> objects,
      List<DetectedFace> faces,
      double compositionScore,
      double exposureScore,
      double sharpnessScore,
      String lightingCondition,
      String dominantMood,
      double actionLevel,
      bool isSignificantMoment,
      List<String>? audioTypes,
      List<String>? detectedActions,
      List<TimelineMarker>? keyMoments,
      Map<String, dynamic>? additionalData});
}

/// @nodoc
class __$$MediaAnalysisImplCopyWithImpl<$Res>
    extends _$MediaAnalysisCopyWithImpl<$Res, _$MediaAnalysisImpl>
    implements _$$MediaAnalysisImplCopyWith<$Res> {
  __$$MediaAnalysisImplCopyWithImpl(
      _$MediaAnalysisImpl _value, $Res Function(_$MediaAnalysisImpl) _then)
      : super(_value, _then);

  /// Create a copy of MediaAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sceneType = null,
    Object? tags = null,
    Object? objects = null,
    Object? faces = null,
    Object? compositionScore = null,
    Object? exposureScore = null,
    Object? sharpnessScore = null,
    Object? lightingCondition = null,
    Object? dominantMood = null,
    Object? actionLevel = null,
    Object? isSignificantMoment = null,
    Object? audioTypes = freezed,
    Object? detectedActions = freezed,
    Object? keyMoments = freezed,
    Object? additionalData = freezed,
  }) {
    return _then(_$MediaAnalysisImpl(
      sceneType: null == sceneType
          ? _value.sceneType
          : sceneType // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      objects: null == objects
          ? _value._objects
          : objects // ignore: cast_nullable_to_non_nullable
              as List<DetectedObject>,
      faces: null == faces
          ? _value._faces
          : faces // ignore: cast_nullable_to_non_nullable
              as List<DetectedFace>,
      compositionScore: null == compositionScore
          ? _value.compositionScore
          : compositionScore // ignore: cast_nullable_to_non_nullable
              as double,
      exposureScore: null == exposureScore
          ? _value.exposureScore
          : exposureScore // ignore: cast_nullable_to_non_nullable
              as double,
      sharpnessScore: null == sharpnessScore
          ? _value.sharpnessScore
          : sharpnessScore // ignore: cast_nullable_to_non_nullable
              as double,
      lightingCondition: null == lightingCondition
          ? _value.lightingCondition
          : lightingCondition // ignore: cast_nullable_to_non_nullable
              as String,
      dominantMood: null == dominantMood
          ? _value.dominantMood
          : dominantMood // ignore: cast_nullable_to_non_nullable
              as String,
      actionLevel: null == actionLevel
          ? _value.actionLevel
          : actionLevel // ignore: cast_nullable_to_non_nullable
              as double,
      isSignificantMoment: null == isSignificantMoment
          ? _value.isSignificantMoment
          : isSignificantMoment // ignore: cast_nullable_to_non_nullable
              as bool,
      audioTypes: freezed == audioTypes
          ? _value._audioTypes
          : audioTypes // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      detectedActions: freezed == detectedActions
          ? _value._detectedActions
          : detectedActions // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      keyMoments: freezed == keyMoments
          ? _value._keyMoments
          : keyMoments // ignore: cast_nullable_to_non_nullable
              as List<TimelineMarker>?,
      additionalData: freezed == additionalData
          ? _value._additionalData
          : additionalData // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MediaAnalysisImpl
    with DiagnosticableTreeMixin
    implements _MediaAnalysis {
  const _$MediaAnalysisImpl(
      {required this.sceneType,
      required final List<String> tags,
      required final List<DetectedObject> objects,
      required final List<DetectedFace> faces,
      required this.compositionScore,
      required this.exposureScore,
      required this.sharpnessScore,
      required this.lightingCondition,
      required this.dominantMood,
      required this.actionLevel,
      required this.isSignificantMoment,
      final List<String>? audioTypes,
      final List<String>? detectedActions,
      final List<TimelineMarker>? keyMoments,
      final Map<String, dynamic>? additionalData})
      : _tags = tags,
        _objects = objects,
        _faces = faces,
        _audioTypes = audioTypes,
        _detectedActions = detectedActions,
        _keyMoments = keyMoments,
        _additionalData = additionalData;

  factory _$MediaAnalysisImpl.fromJson(Map<String, dynamic> json) =>
      _$$MediaAnalysisImplFromJson(json);

// Scene analysis
  @override
  final String sceneType;
// e.g., "beach", "city", "mountain"
  final List<String> _tags;
// e.g., "beach", "city", "mountain"
  @override
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

// e.g., ["sunset", "ocean", "palm trees"]
  final List<DetectedObject> _objects;
// e.g., ["sunset", "ocean", "palm trees"]
  @override
  List<DetectedObject> get objects {
    if (_objects is EqualUnmodifiableListView) return _objects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_objects);
  }

  final List<DetectedFace> _faces;
  @override
  List<DetectedFace> get faces {
    if (_faces is EqualUnmodifiableListView) return _faces;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_faces);
  }

// Technical analysis
  @override
  final double compositionScore;
// 0-1 score for rule of thirds, etc.
  @override
  final double exposureScore;
// 0-1 score for proper exposure
  @override
  final double sharpnessScore;
// 0-1 score for focus/sharpness
  @override
  final String lightingCondition;
// e.g., "golden hour", "harsh midday"
// Emotional/contextual analysis
  @override
  final String dominantMood;
// e.g., "peaceful", "energetic"
  @override
  final double actionLevel;
// 0-1 score for amount of motion/action
  @override
  final bool isSignificantMoment;
// true for key moments in the timeline
// Video-specific analysis
  final List<String>? _audioTypes;
// true for key moments in the timeline
// Video-specific analysis
  @override
  List<String>? get audioTypes {
    final value = _audioTypes;
    if (value == null) return null;
    if (_audioTypes is EqualUnmodifiableListView) return _audioTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

// e.g., ["speech", "music", "ambient"]
  final List<String>? _detectedActions;
// e.g., ["speech", "music", "ambient"]
  @override
  List<String>? get detectedActions {
    final value = _detectedActions;
    if (value == null) return null;
    if (_detectedActions is EqualUnmodifiableListView) return _detectedActions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

// e.g., ["walking", "swimming"]
  final List<TimelineMarker>? _keyMoments;
// e.g., ["walking", "swimming"]
  @override
  List<TimelineMarker>? get keyMoments {
    final value = _keyMoments;
    if (value == null) return null;
    if (_keyMoments is EqualUnmodifiableListView) return _keyMoments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

// significant moments in the video
// Additional analysis data
  final Map<String, dynamic>? _additionalData;
// significant moments in the video
// Additional analysis data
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
    return 'MediaAnalysis(sceneType: $sceneType, tags: $tags, objects: $objects, faces: $faces, compositionScore: $compositionScore, exposureScore: $exposureScore, sharpnessScore: $sharpnessScore, lightingCondition: $lightingCondition, dominantMood: $dominantMood, actionLevel: $actionLevel, isSignificantMoment: $isSignificantMoment, audioTypes: $audioTypes, detectedActions: $detectedActions, keyMoments: $keyMoments, additionalData: $additionalData)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'MediaAnalysis'))
      ..add(DiagnosticsProperty('sceneType', sceneType))
      ..add(DiagnosticsProperty('tags', tags))
      ..add(DiagnosticsProperty('objects', objects))
      ..add(DiagnosticsProperty('faces', faces))
      ..add(DiagnosticsProperty('compositionScore', compositionScore))
      ..add(DiagnosticsProperty('exposureScore', exposureScore))
      ..add(DiagnosticsProperty('sharpnessScore', sharpnessScore))
      ..add(DiagnosticsProperty('lightingCondition', lightingCondition))
      ..add(DiagnosticsProperty('dominantMood', dominantMood))
      ..add(DiagnosticsProperty('actionLevel', actionLevel))
      ..add(DiagnosticsProperty('isSignificantMoment', isSignificantMoment))
      ..add(DiagnosticsProperty('audioTypes', audioTypes))
      ..add(DiagnosticsProperty('detectedActions', detectedActions))
      ..add(DiagnosticsProperty('keyMoments', keyMoments))
      ..add(DiagnosticsProperty('additionalData', additionalData));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MediaAnalysisImpl &&
            (identical(other.sceneType, sceneType) ||
                other.sceneType == sceneType) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            const DeepCollectionEquality().equals(other._objects, _objects) &&
            const DeepCollectionEquality().equals(other._faces, _faces) &&
            (identical(other.compositionScore, compositionScore) ||
                other.compositionScore == compositionScore) &&
            (identical(other.exposureScore, exposureScore) ||
                other.exposureScore == exposureScore) &&
            (identical(other.sharpnessScore, sharpnessScore) ||
                other.sharpnessScore == sharpnessScore) &&
            (identical(other.lightingCondition, lightingCondition) ||
                other.lightingCondition == lightingCondition) &&
            (identical(other.dominantMood, dominantMood) ||
                other.dominantMood == dominantMood) &&
            (identical(other.actionLevel, actionLevel) ||
                other.actionLevel == actionLevel) &&
            (identical(other.isSignificantMoment, isSignificantMoment) ||
                other.isSignificantMoment == isSignificantMoment) &&
            const DeepCollectionEquality()
                .equals(other._audioTypes, _audioTypes) &&
            const DeepCollectionEquality()
                .equals(other._detectedActions, _detectedActions) &&
            const DeepCollectionEquality()
                .equals(other._keyMoments, _keyMoments) &&
            const DeepCollectionEquality()
                .equals(other._additionalData, _additionalData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      sceneType,
      const DeepCollectionEquality().hash(_tags),
      const DeepCollectionEquality().hash(_objects),
      const DeepCollectionEquality().hash(_faces),
      compositionScore,
      exposureScore,
      sharpnessScore,
      lightingCondition,
      dominantMood,
      actionLevel,
      isSignificantMoment,
      const DeepCollectionEquality().hash(_audioTypes),
      const DeepCollectionEquality().hash(_detectedActions),
      const DeepCollectionEquality().hash(_keyMoments),
      const DeepCollectionEquality().hash(_additionalData));

  /// Create a copy of MediaAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MediaAnalysisImplCopyWith<_$MediaAnalysisImpl> get copyWith =>
      __$$MediaAnalysisImplCopyWithImpl<_$MediaAnalysisImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MediaAnalysisImplToJson(
      this,
    );
  }
}

abstract class _MediaAnalysis implements MediaAnalysis {
  const factory _MediaAnalysis(
      {required final String sceneType,
      required final List<String> tags,
      required final List<DetectedObject> objects,
      required final List<DetectedFace> faces,
      required final double compositionScore,
      required final double exposureScore,
      required final double sharpnessScore,
      required final String lightingCondition,
      required final String dominantMood,
      required final double actionLevel,
      required final bool isSignificantMoment,
      final List<String>? audioTypes,
      final List<String>? detectedActions,
      final List<TimelineMarker>? keyMoments,
      final Map<String, dynamic>? additionalData}) = _$MediaAnalysisImpl;

  factory _MediaAnalysis.fromJson(Map<String, dynamic> json) =
      _$MediaAnalysisImpl.fromJson;

// Scene analysis
  @override
  String get sceneType; // e.g., "beach", "city", "mountain"
  @override
  List<String> get tags; // e.g., ["sunset", "ocean", "palm trees"]
  @override
  List<DetectedObject> get objects;
  @override
  List<DetectedFace> get faces; // Technical analysis
  @override
  double get compositionScore; // 0-1 score for rule of thirds, etc.
  @override
  double get exposureScore; // 0-1 score for proper exposure
  @override
  double get sharpnessScore; // 0-1 score for focus/sharpness
  @override
  String get lightingCondition; // e.g., "golden hour", "harsh midday"
// Emotional/contextual analysis
  @override
  String get dominantMood; // e.g., "peaceful", "energetic"
  @override
  double get actionLevel; // 0-1 score for amount of motion/action
  @override
  bool get isSignificantMoment; // true for key moments in the timeline
// Video-specific analysis
  @override
  List<String>? get audioTypes; // e.g., ["speech", "music", "ambient"]
  @override
  List<String>? get detectedActions; // e.g., ["walking", "swimming"]
  @override
  List<TimelineMarker>? get keyMoments; // significant moments in the video
// Additional analysis data
  @override
  Map<String, dynamic>? get additionalData;

  /// Create a copy of MediaAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MediaAnalysisImplCopyWith<_$MediaAnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DetectedObject _$DetectedObjectFromJson(Map<String, dynamic> json) {
  return _DetectedObject.fromJson(json);
}

/// @nodoc
mixin _$DetectedObject {
  String get label => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  BoundingBox get boundingBox => throw _privateConstructorUsedError;

  /// Serializes this DetectedObject to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DetectedObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DetectedObjectCopyWith<DetectedObject> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetectedObjectCopyWith<$Res> {
  factory $DetectedObjectCopyWith(
          DetectedObject value, $Res Function(DetectedObject) then) =
      _$DetectedObjectCopyWithImpl<$Res, DetectedObject>;
  @useResult
  $Res call({String label, double confidence, BoundingBox boundingBox});

  $BoundingBoxCopyWith<$Res> get boundingBox;
}

/// @nodoc
class _$DetectedObjectCopyWithImpl<$Res, $Val extends DetectedObject>
    implements $DetectedObjectCopyWith<$Res> {
  _$DetectedObjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DetectedObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? confidence = null,
    Object? boundingBox = null,
  }) {
    return _then(_value.copyWith(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      boundingBox: null == boundingBox
          ? _value.boundingBox
          : boundingBox // ignore: cast_nullable_to_non_nullable
              as BoundingBox,
    ) as $Val);
  }

  /// Create a copy of DetectedObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BoundingBoxCopyWith<$Res> get boundingBox {
    return $BoundingBoxCopyWith<$Res>(_value.boundingBox, (value) {
      return _then(_value.copyWith(boundingBox: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DetectedObjectImplCopyWith<$Res>
    implements $DetectedObjectCopyWith<$Res> {
  factory _$$DetectedObjectImplCopyWith(_$DetectedObjectImpl value,
          $Res Function(_$DetectedObjectImpl) then) =
      __$$DetectedObjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, double confidence, BoundingBox boundingBox});

  @override
  $BoundingBoxCopyWith<$Res> get boundingBox;
}

/// @nodoc
class __$$DetectedObjectImplCopyWithImpl<$Res>
    extends _$DetectedObjectCopyWithImpl<$Res, _$DetectedObjectImpl>
    implements _$$DetectedObjectImplCopyWith<$Res> {
  __$$DetectedObjectImplCopyWithImpl(
      _$DetectedObjectImpl _value, $Res Function(_$DetectedObjectImpl) _then)
      : super(_value, _then);

  /// Create a copy of DetectedObject
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? confidence = null,
    Object? boundingBox = null,
  }) {
    return _then(_$DetectedObjectImpl(
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      boundingBox: null == boundingBox
          ? _value.boundingBox
          : boundingBox // ignore: cast_nullable_to_non_nullable
              as BoundingBox,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DetectedObjectImpl
    with DiagnosticableTreeMixin
    implements _DetectedObject {
  const _$DetectedObjectImpl(
      {required this.label,
      required this.confidence,
      required this.boundingBox});

  factory _$DetectedObjectImpl.fromJson(Map<String, dynamic> json) =>
      _$$DetectedObjectImplFromJson(json);

  @override
  final String label;
  @override
  final double confidence;
  @override
  final BoundingBox boundingBox;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DetectedObject(label: $label, confidence: $confidence, boundingBox: $boundingBox)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DetectedObject'))
      ..add(DiagnosticsProperty('label', label))
      ..add(DiagnosticsProperty('confidence', confidence))
      ..add(DiagnosticsProperty('boundingBox', boundingBox));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DetectedObjectImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.boundingBox, boundingBox) ||
                other.boundingBox == boundingBox));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, confidence, boundingBox);

  /// Create a copy of DetectedObject
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DetectedObjectImplCopyWith<_$DetectedObjectImpl> get copyWith =>
      __$$DetectedObjectImplCopyWithImpl<_$DetectedObjectImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DetectedObjectImplToJson(
      this,
    );
  }
}

abstract class _DetectedObject implements DetectedObject {
  const factory _DetectedObject(
      {required final String label,
      required final double confidence,
      required final BoundingBox boundingBox}) = _$DetectedObjectImpl;

  factory _DetectedObject.fromJson(Map<String, dynamic> json) =
      _$DetectedObjectImpl.fromJson;

  @override
  String get label;
  @override
  double get confidence;
  @override
  BoundingBox get boundingBox;

  /// Create a copy of DetectedObject
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DetectedObjectImplCopyWith<_$DetectedObjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DetectedFace _$DetectedFaceFromJson(Map<String, dynamic> json) {
  return _DetectedFace.fromJson(json);
}

/// @nodoc
mixin _$DetectedFace {
  BoundingBox get boundingBox => throw _privateConstructorUsedError;
  double? get confidence => throw _privateConstructorUsedError;
  bool? get isSmiling => throw _privateConstructorUsedError;
  String? get emotion => throw _privateConstructorUsedError;
  double? get age => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  Map<String, double>? get landmarks => throw _privateConstructorUsedError;

  /// Serializes this DetectedFace to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DetectedFace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DetectedFaceCopyWith<DetectedFace> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetectedFaceCopyWith<$Res> {
  factory $DetectedFaceCopyWith(
          DetectedFace value, $Res Function(DetectedFace) then) =
      _$DetectedFaceCopyWithImpl<$Res, DetectedFace>;
  @useResult
  $Res call(
      {BoundingBox boundingBox,
      double? confidence,
      bool? isSmiling,
      String? emotion,
      double? age,
      String? gender,
      Map<String, double>? landmarks});

  $BoundingBoxCopyWith<$Res> get boundingBox;
}

/// @nodoc
class _$DetectedFaceCopyWithImpl<$Res, $Val extends DetectedFace>
    implements $DetectedFaceCopyWith<$Res> {
  _$DetectedFaceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DetectedFace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? boundingBox = null,
    Object? confidence = freezed,
    Object? isSmiling = freezed,
    Object? emotion = freezed,
    Object? age = freezed,
    Object? gender = freezed,
    Object? landmarks = freezed,
  }) {
    return _then(_value.copyWith(
      boundingBox: null == boundingBox
          ? _value.boundingBox
          : boundingBox // ignore: cast_nullable_to_non_nullable
              as BoundingBox,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      isSmiling: freezed == isSmiling
          ? _value.isSmiling
          : isSmiling // ignore: cast_nullable_to_non_nullable
              as bool?,
      emotion: freezed == emotion
          ? _value.emotion
          : emotion // ignore: cast_nullable_to_non_nullable
              as String?,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as double?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      landmarks: freezed == landmarks
          ? _value.landmarks
          : landmarks // ignore: cast_nullable_to_non_nullable
              as Map<String, double>?,
    ) as $Val);
  }

  /// Create a copy of DetectedFace
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BoundingBoxCopyWith<$Res> get boundingBox {
    return $BoundingBoxCopyWith<$Res>(_value.boundingBox, (value) {
      return _then(_value.copyWith(boundingBox: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DetectedFaceImplCopyWith<$Res>
    implements $DetectedFaceCopyWith<$Res> {
  factory _$$DetectedFaceImplCopyWith(
          _$DetectedFaceImpl value, $Res Function(_$DetectedFaceImpl) then) =
      __$$DetectedFaceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {BoundingBox boundingBox,
      double? confidence,
      bool? isSmiling,
      String? emotion,
      double? age,
      String? gender,
      Map<String, double>? landmarks});

  @override
  $BoundingBoxCopyWith<$Res> get boundingBox;
}

/// @nodoc
class __$$DetectedFaceImplCopyWithImpl<$Res>
    extends _$DetectedFaceCopyWithImpl<$Res, _$DetectedFaceImpl>
    implements _$$DetectedFaceImplCopyWith<$Res> {
  __$$DetectedFaceImplCopyWithImpl(
      _$DetectedFaceImpl _value, $Res Function(_$DetectedFaceImpl) _then)
      : super(_value, _then);

  /// Create a copy of DetectedFace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? boundingBox = null,
    Object? confidence = freezed,
    Object? isSmiling = freezed,
    Object? emotion = freezed,
    Object? age = freezed,
    Object? gender = freezed,
    Object? landmarks = freezed,
  }) {
    return _then(_$DetectedFaceImpl(
      boundingBox: null == boundingBox
          ? _value.boundingBox
          : boundingBox // ignore: cast_nullable_to_non_nullable
              as BoundingBox,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      isSmiling: freezed == isSmiling
          ? _value.isSmiling
          : isSmiling // ignore: cast_nullable_to_non_nullable
              as bool?,
      emotion: freezed == emotion
          ? _value.emotion
          : emotion // ignore: cast_nullable_to_non_nullable
              as String?,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as double?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      landmarks: freezed == landmarks
          ? _value._landmarks
          : landmarks // ignore: cast_nullable_to_non_nullable
              as Map<String, double>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DetectedFaceImpl with DiagnosticableTreeMixin implements _DetectedFace {
  const _$DetectedFaceImpl(
      {required this.boundingBox,
      this.confidence,
      this.isSmiling,
      this.emotion,
      this.age,
      this.gender,
      final Map<String, double>? landmarks})
      : _landmarks = landmarks;

  factory _$DetectedFaceImpl.fromJson(Map<String, dynamic> json) =>
      _$$DetectedFaceImplFromJson(json);

  @override
  final BoundingBox boundingBox;
  @override
  final double? confidence;
  @override
  final bool? isSmiling;
  @override
  final String? emotion;
  @override
  final double? age;
  @override
  final String? gender;
  final Map<String, double>? _landmarks;
  @override
  Map<String, double>? get landmarks {
    final value = _landmarks;
    if (value == null) return null;
    if (_landmarks is EqualUnmodifiableMapView) return _landmarks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DetectedFace(boundingBox: $boundingBox, confidence: $confidence, isSmiling: $isSmiling, emotion: $emotion, age: $age, gender: $gender, landmarks: $landmarks)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DetectedFace'))
      ..add(DiagnosticsProperty('boundingBox', boundingBox))
      ..add(DiagnosticsProperty('confidence', confidence))
      ..add(DiagnosticsProperty('isSmiling', isSmiling))
      ..add(DiagnosticsProperty('emotion', emotion))
      ..add(DiagnosticsProperty('age', age))
      ..add(DiagnosticsProperty('gender', gender))
      ..add(DiagnosticsProperty('landmarks', landmarks));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DetectedFaceImpl &&
            (identical(other.boundingBox, boundingBox) ||
                other.boundingBox == boundingBox) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.isSmiling, isSmiling) ||
                other.isSmiling == isSmiling) &&
            (identical(other.emotion, emotion) || other.emotion == emotion) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            const DeepCollectionEquality()
                .equals(other._landmarks, _landmarks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      boundingBox,
      confidence,
      isSmiling,
      emotion,
      age,
      gender,
      const DeepCollectionEquality().hash(_landmarks));

  /// Create a copy of DetectedFace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DetectedFaceImplCopyWith<_$DetectedFaceImpl> get copyWith =>
      __$$DetectedFaceImplCopyWithImpl<_$DetectedFaceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DetectedFaceImplToJson(
      this,
    );
  }
}

abstract class _DetectedFace implements DetectedFace {
  const factory _DetectedFace(
      {required final BoundingBox boundingBox,
      final double? confidence,
      final bool? isSmiling,
      final String? emotion,
      final double? age,
      final String? gender,
      final Map<String, double>? landmarks}) = _$DetectedFaceImpl;

  factory _DetectedFace.fromJson(Map<String, dynamic> json) =
      _$DetectedFaceImpl.fromJson;

  @override
  BoundingBox get boundingBox;
  @override
  double? get confidence;
  @override
  bool? get isSmiling;
  @override
  String? get emotion;
  @override
  double? get age;
  @override
  String? get gender;
  @override
  Map<String, double>? get landmarks;

  /// Create a copy of DetectedFace
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DetectedFaceImplCopyWith<_$DetectedFaceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BoundingBox _$BoundingBoxFromJson(Map<String, dynamic> json) {
  return _BoundingBox.fromJson(json);
}

/// @nodoc
mixin _$BoundingBox {
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  double get width => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;

  /// Serializes this BoundingBox to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BoundingBoxCopyWith<BoundingBox> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BoundingBoxCopyWith<$Res> {
  factory $BoundingBoxCopyWith(
          BoundingBox value, $Res Function(BoundingBox) then) =
      _$BoundingBoxCopyWithImpl<$Res, BoundingBox>;
  @useResult
  $Res call({double x, double y, double width, double height});
}

/// @nodoc
class _$BoundingBoxCopyWithImpl<$Res, $Val extends BoundingBox>
    implements $BoundingBoxCopyWith<$Res> {
  _$BoundingBoxCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_value.copyWith(
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BoundingBoxImplCopyWith<$Res>
    implements $BoundingBoxCopyWith<$Res> {
  factory _$$BoundingBoxImplCopyWith(
          _$BoundingBoxImpl value, $Res Function(_$BoundingBoxImpl) then) =
      __$$BoundingBoxImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double x, double y, double width, double height});
}

/// @nodoc
class __$$BoundingBoxImplCopyWithImpl<$Res>
    extends _$BoundingBoxCopyWithImpl<$Res, _$BoundingBoxImpl>
    implements _$$BoundingBoxImplCopyWith<$Res> {
  __$$BoundingBoxImplCopyWithImpl(
      _$BoundingBoxImpl _value, $Res Function(_$BoundingBoxImpl) _then)
      : super(_value, _then);

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_$BoundingBoxImpl(
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BoundingBoxImpl with DiagnosticableTreeMixin implements _BoundingBox {
  const _$BoundingBoxImpl(
      {required this.x,
      required this.y,
      required this.width,
      required this.height});

  factory _$BoundingBoxImpl.fromJson(Map<String, dynamic> json) =>
      _$$BoundingBoxImplFromJson(json);

  @override
  final double x;
  @override
  final double y;
  @override
  final double width;
  @override
  final double height;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'BoundingBox(x: $x, y: $y, width: $width, height: $height)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'BoundingBox'))
      ..add(DiagnosticsProperty('x', x))
      ..add(DiagnosticsProperty('y', y))
      ..add(DiagnosticsProperty('width', width))
      ..add(DiagnosticsProperty('height', height));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BoundingBoxImpl &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, x, y, width, height);

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BoundingBoxImplCopyWith<_$BoundingBoxImpl> get copyWith =>
      __$$BoundingBoxImplCopyWithImpl<_$BoundingBoxImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BoundingBoxImplToJson(
      this,
    );
  }
}

abstract class _BoundingBox implements BoundingBox {
  const factory _BoundingBox(
      {required final double x,
      required final double y,
      required final double width,
      required final double height}) = _$BoundingBoxImpl;

  factory _BoundingBox.fromJson(Map<String, dynamic> json) =
      _$BoundingBoxImpl.fromJson;

  @override
  double get x;
  @override
  double get y;
  @override
  double get width;
  @override
  double get height;

  /// Create a copy of BoundingBox
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BoundingBoxImplCopyWith<_$BoundingBoxImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TimelineMarker _$TimelineMarkerFromJson(Map<String, dynamic> json) {
  return _TimelineMarker.fromJson(json);
}

/// @nodoc
mixin _$TimelineMarker {
  Duration get timestamp => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // e.g., "action", "scene_change", "highlight"
  double get significance => throw _privateConstructorUsedError;

  /// Serializes this TimelineMarker to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimelineMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimelineMarkerCopyWith<TimelineMarker> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimelineMarkerCopyWith<$Res> {
  factory $TimelineMarkerCopyWith(
          TimelineMarker value, $Res Function(TimelineMarker) then) =
      _$TimelineMarkerCopyWithImpl<$Res, TimelineMarker>;
  @useResult
  $Res call(
      {Duration timestamp,
      String description,
      String type,
      double significance});
}

/// @nodoc
class _$TimelineMarkerCopyWithImpl<$Res, $Val extends TimelineMarker>
    implements $TimelineMarkerCopyWith<$Res> {
  _$TimelineMarkerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimelineMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? description = null,
    Object? type = null,
    Object? significance = null,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as Duration,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      significance: null == significance
          ? _value.significance
          : significance // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TimelineMarkerImplCopyWith<$Res>
    implements $TimelineMarkerCopyWith<$Res> {
  factory _$$TimelineMarkerImplCopyWith(_$TimelineMarkerImpl value,
          $Res Function(_$TimelineMarkerImpl) then) =
      __$$TimelineMarkerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Duration timestamp,
      String description,
      String type,
      double significance});
}

/// @nodoc
class __$$TimelineMarkerImplCopyWithImpl<$Res>
    extends _$TimelineMarkerCopyWithImpl<$Res, _$TimelineMarkerImpl>
    implements _$$TimelineMarkerImplCopyWith<$Res> {
  __$$TimelineMarkerImplCopyWithImpl(
      _$TimelineMarkerImpl _value, $Res Function(_$TimelineMarkerImpl) _then)
      : super(_value, _then);

  /// Create a copy of TimelineMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? description = null,
    Object? type = null,
    Object? significance = null,
  }) {
    return _then(_$TimelineMarkerImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as Duration,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      significance: null == significance
          ? _value.significance
          : significance // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TimelineMarkerImpl
    with DiagnosticableTreeMixin
    implements _TimelineMarker {
  const _$TimelineMarkerImpl(
      {required this.timestamp,
      required this.description,
      required this.type,
      required this.significance});

  factory _$TimelineMarkerImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimelineMarkerImplFromJson(json);

  @override
  final Duration timestamp;
  @override
  final String description;
  @override
  final String type;
// e.g., "action", "scene_change", "highlight"
  @override
  final double significance;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TimelineMarker(timestamp: $timestamp, description: $description, type: $type, significance: $significance)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TimelineMarker'))
      ..add(DiagnosticsProperty('timestamp', timestamp))
      ..add(DiagnosticsProperty('description', description))
      ..add(DiagnosticsProperty('type', type))
      ..add(DiagnosticsProperty('significance', significance));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimelineMarkerImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.significance, significance) ||
                other.significance == significance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, timestamp, description, type, significance);

  /// Create a copy of TimelineMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimelineMarkerImplCopyWith<_$TimelineMarkerImpl> get copyWith =>
      __$$TimelineMarkerImplCopyWithImpl<_$TimelineMarkerImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TimelineMarkerImplToJson(
      this,
    );
  }
}

abstract class _TimelineMarker implements TimelineMarker {
  const factory _TimelineMarker(
      {required final Duration timestamp,
      required final String description,
      required final String type,
      required final double significance}) = _$TimelineMarkerImpl;

  factory _TimelineMarker.fromJson(Map<String, dynamic> json) =
      _$TimelineMarkerImpl.fromJson;

  @override
  Duration get timestamp;
  @override
  String get description;
  @override
  String get type; // e.g., "action", "scene_change", "highlight"
  @override
  double get significance;

  /// Create a copy of TimelineMarker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimelineMarkerImplCopyWith<_$TimelineMarkerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
