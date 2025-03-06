import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'story_model.freezed.dart';
part 'story_model.g.dart';

// DateTime _timestampFromJson(Timestamp timestamp) {
//   return timestamp.toDate();
// }

// Timestamp _timestampToJson(DateTime date) {
//   return Timestamp.fromDate(date);
// }

// DateTime? _nullableTimestampFromJson(Timestamp? timestamp) {
//   return timestamp?.toDate();
// }

// Timestamp? _nullableTimestampToJson(DateTime? date) {
//   return date != null ? Timestamp.fromDate(date) : null;
// }

@freezed
class Story with _$Story {
  const factory Story({
    required String id,
    required String userId,
    required String title,
    required String location,
    required DateTime date,
    required List<String> photoUrls,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default('') String narrative,
    @Default([]) List<String> tags,
    @Default('') String mood,
    @Default([]) List<String> people,
    @Default(true) bool isPublic,
    @Default([]) List<String> likes,
    @Default(0) int viewCount,
  }) = _Story;

  factory Story.fromJson(Map<String, dynamic> json) => _$StoryFromJson(json);

  factory Story.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Story(
      id: doc.id,
      userId: data['userId'] as String,
      title: data['title'] as String,
      location: data['location'] as String,
      date: (data['date'] as Timestamp).toDate(),
      photoUrls: List<String>.from(data['photoUrls']),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      narrative: data['narrative'] as String? ?? '',
      tags: List<String>.from(data['tags'] ?? []),
      mood: data['mood'] as String? ?? '',
      people: List<String>.from(data['people'] ?? []),
      isPublic: data['isPublic'] as bool? ?? true,
      likes: List<String>.from(data['likes'] ?? []),
      viewCount: data['viewCount'] as int? ?? 0,
    );
  }
}

extension StoryX on Story {
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'title': title,
      'location': location,
      'date': Timestamp.fromDate(date),
      'photoUrls': photoUrls,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'narrative': narrative,
      'tags': tags,
      'mood': mood,
      'people': people,
      'isPublic': isPublic,
      'likes': likes,
      'viewCount': viewCount,
    };
  }
} 