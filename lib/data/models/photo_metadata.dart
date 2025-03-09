import 'package:freezed_annotation/freezed_annotation.dart';

part 'photo_metadata.freezed.dart';
part 'photo_metadata.g.dart';

@freezed
class PhotoMetadata with _$PhotoMetadata {
  const factory PhotoMetadata({
    required String photoId,
    required DateTime timestamp,
    required List<String> detectedObjects,
    required List<String> people,
    required String dominantMood,
    required Map<String, double> sceneAttributes,
    String? location,
    double? latitude,
    double? longitude,
    Map<String, double>? weatherData,
  }) = _PhotoMetadata;

  factory PhotoMetadata.fromJson(Map<String, dynamic> json) =>
      _$PhotoMetadataFromJson(json);
}

@freezed
class StoryBatch with _$StoryBatch {
  const factory StoryBatch({
    required String batchId,
    required List<PhotoMetadata> photos,
    required DateTime createdAt,
    required String userId,
    @Default(false) bool isProcessed,
    String? generatedStory,
    String? error,
  }) = _StoryBatch;

  factory StoryBatch.fromJson(Map<String, dynamic> json) =>
      _$StoryBatchFromJson(json);
}
