part of 'magnetic_scrub.dart';

/// Immutable physics configuration for magnetic-detent scrubbing across stops.
///
/// Pure Dart (zero Flutter imports). Supports equal or uneven [stops] along a
/// single axis in logical pixels.
class ScrubPhysics {
  ScrubPhysics({
    required this.stops,
    this.detentRadiusPx = 70.0,
    this.detentStrength = 0.97,
    this.commitThreshold = 0.25,
    this.flickVelocity = 250.0,
    this.flickProjectionSeconds = 0.18,
  }) : assert(stops.length >= 2, 'ScrubPhysics requires at least 2 stops'),
       assert(detentRadiusPx > 0, 'detentRadiusPx must be > 0'),
       assert(
         detentStrength >= 0 && detentStrength <= 1,
         'detentStrength must be in [0, 1]',
       ),
       assert(
         commitThreshold > 0 && commitThreshold < 0.5,
         'commitThreshold must be in (0, 0.5)',
       ),
       assert(flickVelocity > 0, 'flickVelocity must be > 0'),
       assert(
         flickProjectionSeconds >= 0,
         'flickProjectionSeconds must be >= 0',
       ),
       assert(_areAscending(stops), 'stops must be strictly ascending');

  /// Stop positions in logical pixels along the scrub axis.
  final List<double> stops;

  /// Pixel radius around each stop where magnetic detent resistance applies.
  final double detentRadiusPx;

  /// Resistance strength in `[0, 1]` at the center of a stop.
  final double detentStrength;

  /// Index-space distance past a neighbor boundary (`stop ± threshold`) that
  /// commits selection mid-drag.
  final double commitThreshold;

  /// Minimum release velocity in `px/s` to trigger a flick when the drag did
  /// not cross a midpoint.
  final double flickVelocity;

  /// Lookahead time in seconds applied to release velocity for flick targeting.
  final double flickProjectionSeconds;

  int get maxIndex => stops.length - 1;

  static bool _areAscending(List<double> stops) {
    for (var i = 1; i < stops.length; i++) {
      if (stops[i] <= stops[i - 1]) return false;
    }
    return true;
  }

  /// Maps a pixel coordinate along the axis into clamped index space `[0, maxIndex]`.
  double toIndexSpace(double px) {
    if (px <= stops.first) return 0.0;
    if (px >= stops.last) return maxIndex.toDouble();
    for (var i = 0; i < stops.length - 1; i++) {
      final a = stops[i];
      final b = stops[i + 1];
      if (px <= b) {
        return i + (px - a) / (b - a);
      }
    }
    return maxIndex.toDouble();
  }

  /// Maps an index-space coordinate `[0, maxIndex]` back to logical pixels.
  double toPixels(double index) {
    final clamped = index.clamp(0.0, maxIndex.toDouble()).toDouble();
    final i = clamped.floor().clamp(0, stops.length - 2);
    final frac = clamped - i;
    return stops[i] + frac * (stops[i + 1] - stops[i]);
  }

  /// Applies quartic magnetic-detent resistance near each stop.
  double resist(double rawIndex) {
    final clamped = rawIndex.clamp(0.0, maxIndex.toDouble()).toDouble();
    final nearest = clamped.round().clamp(0, maxIndex);
    final distance = clamped - nearest;
    if (distance == 0) return clamped;

    final double segmentPx;
    if (distance < 0 && nearest > 0) {
      segmentPx = stops[nearest] - stops[nearest - 1];
    } else if (distance > 0 && nearest < maxIndex) {
      segmentPx = stops[nearest + 1] - stops[nearest];
    } else {
      segmentPx = (stops.last - stops.first) / maxIndex;
    }

    final radius = math.min(0.49, detentRadiusPx / segmentPx);
    final normalized = distance.abs() / radius;
    if (normalized >= 1.0) return clamped;

    final edge = 1.0 - normalized * normalized;
    final reduction = detentStrength * distance.abs() * edge * edge;
    final resisted = distance.abs() - reduction;
    return nearest + (distance.isNegative ? -resisted : resisted);
  }

  /// Starts a mutable drag session anchored at [initialIndex] and [startPx].
  ScrubSession startSession({
    required int initialIndex,
    required double startPx,
  }) {
    return ScrubSession._(this, initialIndex.clamp(0, maxIndex), startPx);
  }
}

/// Result of a single drag update inside a [ScrubSession].
class ScrubUpdate {
  const ScrubUpdate({
    required this.visualIndex,
    required this.committedIndex,
    required this.crossedStops,
  });

  /// Detent-resisted indicator position in index space.
  final double visualIndex;

  /// Latest committed stop index.
  final int committedIndex;

  /// Stop indices newly crossed during this update (at most once per session).
  final List<int> crossedStops;
}

/// Mutable state for one active drag gesture.
class ScrubSession {
  ScrubSession._(this.physics, int initialIndex, this._startPx)
    : _startIndex = initialIndex,
      _committedIndex = initialIndex,
      _rawIndex = initialIndex.toDouble();

  final ScrubPhysics physics;
  final int _startIndex;
  final double _startPx;
  final Set<int> _haptickedStops = <int>{};
  double _rawIndex;
  int _committedIndex;

  int get committedIndex => _committedIndex;

  /// Advances the drag to [currentPx] along the scrub axis.
  ScrubUpdate update(double currentPx) {
    final anchorPx = physics.toPixels(_startIndex.toDouble());
    final nextIndex = physics.toIndexSpace(anchorPx + (currentPx - _startPx));
    final crossed = <int>[];
    final threshold = physics.commitThreshold;
    var committed = _committedIndex;

    if (nextIndex > _rawIndex) {
      for (var i = 1; i <= physics.maxIndex; i++) {
        if (_rawIndex < i - threshold && nextIndex >= i - threshold) {
          if (_haptickedStops.add(i)) crossed.add(i);
          committed = i;
        }
      }
    } else if (nextIndex < _rawIndex) {
      for (var i = physics.maxIndex - 1; i >= 0; i--) {
        if (_rawIndex > i + threshold && nextIndex <= i + threshold) {
          if (_haptickedStops.add(i)) crossed.add(i);
          committed = i;
        }
      }
    }

    _rawIndex = nextIndex;
    _committedIndex = committed;
    return ScrubUpdate(
      visualIndex: physics.resist(nextIndex),
      committedIndex: committed,
      crossedStops: crossed,
    );
  }

  /// Resolves the final stop index on release with optional flick projection.
  int end(double velocityPxPerSec) {
    var target = _rawIndex.round().clamp(0, physics.maxIndex);
    if (target == _startIndex &&
        velocityPxPerSec.abs() >= physics.flickVelocity) {
      final projectedPx =
          physics.toPixels(_rawIndex) +
          velocityPxPerSec * physics.flickProjectionSeconds;
      final projected = physics
          .toIndexSpace(projectedPx)
          .round()
          .clamp(0, physics.maxIndex);
      target = projected == _startIndex
          ? (_startIndex + velocityPxPerSec.sign.toInt()).clamp(
              0,
              physics.maxIndex,
            )
          : projected;
    }
    _committedIndex = target;
    return target;
  }

  /// Restores the last committed stop on gesture cancel.
  int cancel() => _committedIndex;
}
