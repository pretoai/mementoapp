import 'package:workmanager/workmanager.dart' as workmanager;
// Temporarily commented out due to dependency issues
// import 'package:background_fetch/background_fetch.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/story_repository.dart';
import 'story_generation_service.dart';

// Background task names
const storyGenerationTask = 'com.memento.story.generate';
const storySyncTask = 'com.memento.story.sync';

class BackgroundService {
  static Future<void> initialize() async {
    // Initialize WorkManager for both platforms
    await workmanager.Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );

    // Initialize BackgroundFetch for iOS - temporarily disabled
    // await BackgroundFetch.configure(
    //   BackgroundFetchConfig(
    //     minimumFetchInterval: 15, // Minutes
    //     stopOnTerminate: false,
    //     enableHeadless: true,
    //     requiresBatteryNotLow: false,
    //     requiresCharging: false,
    //     requiresStorageNotLow: false,
    //     requiresDeviceIdle: false,
    //     requiredNetworkType: NetworkType.ANY,
    //   ),
    //   _onBackgroundFetch,
    // );

    // Register tasks
    await _registerTasks();
  }

  static Future<void> _registerTasks() async {
    // Register periodic task for story generation
    await workmanager.Workmanager().registerPeriodicTask(
      storyGenerationTask,
      storyGenerationTask,
      frequency: const Duration(minutes: 15),
      constraints: workmanager.Constraints(
        networkType: workmanager.NetworkType.connected,
        requiresBatteryNotLow: true,
        requiresStorageNotLow: true,
      ),
    );

    // Register periodic task for story syncing
    await workmanager.Workmanager().registerPeriodicTask(
      storySyncTask,
      storySyncTask,
      frequency: const Duration(hours: 1),
      constraints: workmanager.Constraints(
        networkType: workmanager.NetworkType.connected,
      ),
    );
  }

  // Temporarily commented out due to dependency issues
  // static Future<void> _onBackgroundFetch(String taskId) async {
  //   print('Background fetch task: $taskId');
  //
  //   final container = ProviderContainer();
  //
  //   try {
  //     switch (taskId) {
  //       case storyGenerationTask:
  //         await _processStoryGeneration(container);
  //         break;
  //       case storySyncTask:
  //         await _syncStories(container);
  //         break;
  //     }
  //
  //     // Signal completion of the task
  //     BackgroundFetch.finish(taskId);
  //   } catch (e) {
  //     // Signal failure of the task
  //     BackgroundFetch.finish(taskId);
  //     print('Background task failed: $e');
  //   }
  // }

  static Future<void> _processStoryGeneration(
      ProviderContainer container) async {
    final storyRepo = container.read(storyRepositoryProvider);
    final storyGen = container.read(storyGenerationServiceProvider);

    // Get pending story batches
    final pendingBatches = await storyRepo.getPendingUploads();

    for (final batchId in pendingBatches) {
      final batch = await storyRepo.getLocalStoryBatch(batchId);
      if (batch != null && !batch.isProcessed) {
        await storyGen.queueStoryGeneration(batch);
      }
    }
  }

  static Future<void> _syncStories(ProviderContainer container) async {
    final storyRepo = container.read(storyRepositoryProvider);
    await storyRepo.syncPendingUploads();
  }
}

// This is the function that will be called by Workmanager
@pragma('vm:entry-point')
void callbackDispatcher() {
  workmanager.Workmanager().executeTask((taskName, inputData) async {
    try {
      switch (taskName) {
        case storyGenerationTask:
          await _processStoryGeneration(ProviderContainer());
          break;
        case storySyncTask:
          await _syncStories(ProviderContainer());
          break;
      }
      return true;
    } catch (e) {
      print('Background task failed: $e');
      return false;
    }
  });
}

// These are the static methods that will be called by the callback
Future<void> _processStoryGeneration(ProviderContainer container) async {
  final storyRepo = container.read(storyRepositoryProvider);
  final storyGen = container.read(storyGenerationServiceProvider);

  final pendingBatches = await storyRepo.getPendingUploads();

  for (final batchId in pendingBatches) {
    final batch = await storyRepo.getLocalStoryBatch(batchId);
    if (batch != null && !batch.isProcessed) {
      await storyGen.queueStoryGeneration(batch);
    }
  }
}

Future<void> _syncStories(ProviderContainer container) async {
  final storyRepo = container.read(storyRepositoryProvider);
  await storyRepo.syncPendingUploads();
}
