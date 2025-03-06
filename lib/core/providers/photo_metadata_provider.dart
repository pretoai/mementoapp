import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/photo_metadata_service.dart';

final photoMetadataServiceProvider = Provider<PhotoMetadataService>((ref) {
  return PhotoMetadataService();
});

final photoMetadataProvider = FutureProvider.family<PhotoMetadata, String>((ref, filePath) async {
  final service = ref.watch(photoMetadataServiceProvider);
  return service.extractMetadata(filePath);
}); 