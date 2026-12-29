import 'package:amberfly/shared/widgets/magnetic_scrub/magnetic_scrub.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final equalStops = ScrubPhysics(stops: const [50.0, 150.0, 250.0, 350.0]);

  group('ScrubPhysics', () {
    test('asserts on invalid config', () {
      expect(() => ScrubPhysics(stops: const [100.0]), throwsAssertionError);
      expect(
        () => ScrubPhysics(stops: const [100.0, 100.0]),
        throwsAssertionError,
      );
      expect(
        () => ScrubPhysics(stops: const [200.0, 100.0]),
        throwsAssertionError,
      );
      expect(
        () => ScrubPhysics(stops: const [0.0, 100.0], commitThreshold: 0.5),
        throwsAssertionError,
      );
    });

    test('maps equal and uneven stops piecewise linearly', () {
      expect(equalStops.toIndexSpace(0.0), 0.0);
      expect(equalStops.toIndexSpace(50.0), 0.0);
      expect(equalStops.toIndexSpace(200.0), 1.5);
      expect(equalStops.toIndexSpace(400.0), 3.0);

      final uneven = ScrubPhysics(stops: const [20.0, 80.0, 280.0]);
      expect(uneven.toIndexSpace(50.0), closeTo(0.5, 1e-6));
      expect(uneven.toIndexSpace(180.0), closeTo(1.5, 1e-6));
      expect(uneven.toPixels(1.5), closeTo(180.0, 1e-6));
    });

    test('applies detent pull near stop and no resistance outside radius', () {
      // 10px from stop 0 (rawIndex = 0.1) is inside 70px radius -> pulled close to 0
      final resisted = equalStops.resist(0.1);
      expect(resisted, greaterThan(0.0));
      expect(resisted, lessThan(0.02));

      // Halfway between stops (rawIndex = 0.5) on 100px segment -> radius is 0.49 -> no pull
      expect(equalStops.resist(0.5), closeTo(0.5, 1e-6));
    });

    test('commits early at 0.25 and reports each crossed stop once', () {
      final session = equalStops.startSession(initialIndex: 0, startPx: 50.0);

      // 0.70 -> just below 1 - 0.25 (0.75): not committed yet
      final before = session.update(120.0);
      expect(before.committedIndex, 0);
      expect(before.crossedStops, isEmpty);

      // 0.76 -> past 0.75: commits stop 1 + fires haptic once
      final cross1 = session.update(126.0);
      expect(cross1.committedIndex, 1);
      expect(cross1.crossedStops, const [1]);

      // Scrubbing slightly back & forth around stop 1 does not repeat stop 1 haptic
      final wiggle = session.update(122.0);
      expect(wiggle.crossedStops, isEmpty);

      // Fast jump across stops 2 and 3 in one update reports both once
      final jump = session.update(340.0);
      expect(jump.committedIndex, 3);
      expect(jump.crossedStops, const [2, 3]);
    });

    test('flick advances one stop; slow release snaps back; cancel restores', () {
      // Fast right flick from stop 1 after moving only 10px
      final flickSession = equalStops.startSession(
        initialIndex: 1,
        startPx: 150.0,
      );
      flickSession.update(160.0);
      expect(flickSession.end(300.0), 2);

      // Slow release after moving 10px snaps back to 1
      final slowSession = equalStops.startSession(
        initialIndex: 1,
        startPx: 150.0,
      );
      slowSession.update(160.0);
      expect(slowSession.end(40.0), 1);

      // Cancel restores last committed stop
      final cancelSession = equalStops.startSession(
        initialIndex: 0,
        startPx: 50.0,
      );
      cancelSession.update(130.0); // committed 1
      expect(cancelSession.cancel(), 1);
    });
  });
}
