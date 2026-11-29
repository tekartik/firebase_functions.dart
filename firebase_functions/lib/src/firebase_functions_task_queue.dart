import 'package:tekartik_firebase_functions/src/firebase_functions.dart';
import 'package:tekartik_firebase_functions/src/firebase_functions_tasks.dart';

/// Options for a task queue function, passed to
/// [TaskQueueFunctions.onTaskDispatched].
///
/// The queue options ([maxAttempts], [minBackoffSeconds],
/// [maxConcurrentDispatches]) configure the retry and rate limiting of the
/// underlying Cloud Tasks queue; the inherited [GlobalOptions] configure the
/// function itself.
class TaskQueueFunctionOptions extends GlobalOptions {
  /// Maximum number of times a task is attempted (first try included).
  ///
  /// `null` leaves the platform default in effect.
  final int? maxAttempts;

  /// Minimum delay in seconds between two attempts of a failed task.
  ///
  /// `null` leaves the platform default in effect.
  final int? minBackoffSeconds;

  /// Maximum number of tasks of the queue dispatched at the same time.
  ///
  /// `null` leaves the platform default in effect.
  final int? maxConcurrentDispatches;

  /// Creates the options for a task queue function.
  ///
  /// Every parameter is optional; a `null`/omitted value leaves the
  /// corresponding setting at its platform default.
  TaskQueueFunctionOptions({
    this.maxAttempts,
    this.minBackoffSeconds,
    this.maxConcurrentDispatches,
    super.region,
    super.regions,
    super.memory,
    super.timeoutSeconds,
    super.concurrency,
    super.maxInstances,
  });
}

/// Task queue (Cloud Tasks) functions, the entry point to register functions
/// that handle the tasks dispatched by a task queue.
abstract class TaskQueueFunctions {
  /// Registers [handler] to handle the tasks dispatched to the queue
  /// configured by [options].
  ///
  /// A throw in [handler] asks for a retry, up to
  /// [TaskQueueFunctionOptions.maxAttempts].
  ///
  /// Returns the resulting [TaskQueueFunction].
  TaskQueueFunction onTaskDispatched(
    TaskQueueFunctionOptions options,
    TaskQueueHandler handler,
  );
}

/// A function triggered by a task queue, as created by
/// [TaskQueueFunctions.onTaskDispatched].
abstract class TaskQueueFunction implements FirebaseFunction {}

/// Default mixin for [TaskQueueFunctions] implementations; every member
/// throws an [UnimplementedError] unless overridden.
mixin TaskQueueFunctionsDefaultMixin implements TaskQueueFunctions {
  /// {@macro tekartik_firebase_functions.defaultMixinUnimplemented}
  @override
  TaskQueueFunction onTaskDispatched(
    TaskQueueFunctionOptions options,
    TaskQueueHandler handler,
  ) {
    throw UnimplementedError('TaskQueueFunctions.onTaskDispatched');
  }
}
