import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/story_model.dart';

final localStorageServiceProvider =
    Provider<LocalStorageService>((ref) => LocalStorageService());

class StoryVersion {
  final int id;
  final String storyId;
  final String title;
  final String location;
  final DateTime date;
  final List<String> people;
  final String narrative;
  final List<String> tags;
  final String mood;
  final DateTime createdAt;
  final List<String> localPhotoUrls;
  final bool isSynced;

  StoryVersion({
    required this.id,
    required this.storyId,
    required this.title,
    required this.location,
    required this.date,
    required this.people,
    required this.narrative,
    required this.tags,
    required this.mood,
    required this.createdAt,
    required this.localPhotoUrls,
    this.isSynced = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'story_id': storyId,
      'title': title,
      'location': location,
      'date': date.toIso8601String(),
      'people': people.join('|'),
      'narrative': narrative,
      'tags': tags.join('|'),
      'mood': mood,
      'created_at': createdAt.toIso8601String(),
      'local_photo_urls': localPhotoUrls.join('|'),
      'is_synced': isSynced ? 1 : 0,
    };
  }

  factory StoryVersion.fromMap(Map<String, dynamic> map) {
    return StoryVersion(
      id: map['id'],
      storyId: map['story_id'],
      title: map['title'],
      location: map['location'],
      date: DateTime.parse(map['date']),
      people: map['people'].split('|').where((s) => s.isNotEmpty).toList(),
      narrative: map['narrative'],
      tags: map['tags'].split('|').where((s) => s.isNotEmpty).toList(),
      mood: map['mood'],
      createdAt: DateTime.parse(map['created_at']),
      localPhotoUrls: map['local_photo_urls']
          .split('|')
          .where((s) => s.isNotEmpty)
          .toList(),
      isSynced: map['is_synced'] == 1,
    );
  }
}

class LocalStorageService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final Directory documentsDirectory =
        await getApplicationDocumentsDirectory();
    final String path = join(documentsDirectory.path, 'stories.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE stories (
            id TEXT PRIMARY KEY,
            user_id TEXT,
            current_version_id INTEGER,
            created_at TEXT,
            updated_at TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE story_versions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            story_id TEXT,
            title TEXT,
            location TEXT,
            date TEXT,
            people TEXT,
            narrative TEXT,
            tags TEXT,
            mood TEXT,
            created_at TEXT,
            local_photo_urls TEXT,
            is_synced INTEGER DEFAULT 0,
            FOREIGN KEY (story_id) REFERENCES stories (id)
          )
        ''');
      },
    );
  }

  Future<void> saveStory(Story story, List<String> localPhotoUrls) async {
    final db = await database;
    try {
      await db.transaction((txn) async {
        print('Starting story save transaction');

        // Insert or update story
        await txn.insert(
          'stories',
          {
            'id': story.id,
            'user_id': story.userId,
            'created_at': story.createdAt.toIso8601String(),
            'updated_at': story.updatedAt.toIso8601String(),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        print('Story base info saved');

        // Create new version
        final versionId = await txn.insert(
          'story_versions',
          {
            'story_id': story.id,
            'title': story.title,
            'location': story.location,
            'date': story.date.toIso8601String(),
            'people': story.people.join('|'),
            'narrative': story.narrative,
            'tags': story.tags.join('|'),
            'mood': story.mood,
            'created_at': DateTime.now().toIso8601String(),
            'local_photo_urls': localPhotoUrls.join('|'),
            'is_synced': 0, // Mark as not synced initially
          },
        );
        print('Story version created with ID: $versionId');

        // Update story with current version
        await txn.update(
          'stories',
          {'current_version_id': versionId},
          where: 'id = ?',
          whereArgs: [story.id],
        );
        print('Story updated with current version');
      });
      print('Story save transaction completed successfully');
    } catch (e) {
      print('Error in saveStory: $e');
      throw Exception('Failed to save story locally: $e');
    }
  }

  Future<List<StoryVersion>> getStoryVersions(String storyId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'story_versions',
      where: 'story_id = ?',
      whereArgs: [storyId],
      orderBy: 'created_at DESC',
    );

    return List.generate(maps.length, (i) => StoryVersion.fromMap(maps[i]));
  }

  Future<StoryVersion?> getCurrentVersion(String storyId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT v.* FROM story_versions v
      INNER JOIN stories s ON s.id = v.story_id
      WHERE s.id = ? AND s.current_version_id = v.id
    ''', [storyId]);

    if (maps.isEmpty) return null;
    return StoryVersion.fromMap(maps.first);
  }

  Future<void> markVersionAsSynced(int versionId) async {
    final db = await database;
    await db.update(
      'story_versions',
      {'is_synced': 1},
      where: 'id = ?',
      whereArgs: [versionId],
    );
  }

  Future<List<StoryVersion>> getUnsyncedVersions() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'story_versions',
      where: 'is_synced = 0',
    );

    return List.generate(maps.length, (i) => StoryVersion.fromMap(maps[i]));
  }
}
