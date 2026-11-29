import 'package:tekartik_firebase/firebase_mixin.dart';
import 'package:tekartik_firebase_functions/firebase_functions.dart';
import 'package:tekartik_firebase_functions/firebase_functions_tasks.dart';
import 'package:test/test.dart';

class FirebaseFunctionsMock
    with
        FirebaseAppProductMixin<FirebaseFunctions>,
        FirebaseFunctionsDefaultMixin
    implements FirebaseFunctions {}

class TaskQueueFunctionsMock
    with TaskQueueFunctionsDefaultMixin
    implements TaskQueueFunctions {}

void main() {
  group('task queue functions', () {
    test('options', () {
      var options = TaskQueueFunctionOptions(
        maxAttempts: 3,
        minBackoffSeconds: 10,
        maxConcurrentDispatches: 1,
        timeoutSeconds: 360,
      );
      expect(options.maxAttempts, 3);
      expect(options.minBackoffSeconds, 10);
      expect(options.maxConcurrentDispatches, 1);
      expect(options.timeoutSeconds, 360);
      expect(options.region, isNull);
      expect(options.regions, isNull);
      expect(options.memory, isNull);
      expect(options.concurrency, isNull);
      expect(options.maxInstances, isNull);
      expect(options, isA<GlobalOptions>());
    });
    test('options global', () {
      var options = TaskQueueFunctionOptions(
        region: regionBelgium,
        memory: '1GiB',
        concurrency: 2,
        maxInstances: 5,
      );
      expect(options.region, regionBelgium);
      expect(options.memory, '1GiB');
      expect(options.concurrency, 2);
      expect(options.maxInstances, 5);
      expect(options.maxAttempts, isNull);
    });
    test('default mixin', () {
      expect(
        () => FirebaseFunctionsMock().taskQueues,
        throwsUnimplementedError,
      );
      expect(
        () => TaskQueueFunctionsMock().onTaskDispatched(
          TaskQueueFunctionOptions(),
          (request) async {},
        ),
        throwsUnimplementedError,
      );
    });
  });
}
