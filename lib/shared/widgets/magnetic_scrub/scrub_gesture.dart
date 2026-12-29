part of 'magnetic_scrub.dart';

/// Current indicator state exposed by [ScrubGesture].
@immutable
class ScrubState {
  const ScrubState({required this.position, required this.isDragging});

  /// Current indicator position in index space `[0, itemCount - 1]`.
  final double position;

  /// Whether the user is actively dragging the scrub surface.
  final bool isDragging;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScrubState &&
        other.position == position &&
        other.isDragging == isDragging;
  }

  @override
  int get hashCode => Object.hash(position, isDragging);
}

/// Thin, zero-visual gesture wrapper adding magnetic-detent scrubbing along an
/// axis over any rendered bar, dock, or segmented control.
class ScrubGesture extends StatefulWidget {
  const ScrubGesture({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.builder,
    this.itemCount,
    this.stopsBuilder,
    this.axis = Axis.horizontal,
    this.externalPosition,
    this.onStopCrossed,
    this.enabled = true,
    this.detentRadiusPx = 70.0,
    this.detentStrength = 0.97,
    this.commitThreshold = 0.25,
    this.flickVelocity = 250.0,
    this.flickProjectionSeconds = 0.18,
  }) : assert(
         (itemCount != null) != (stopsBuilder != null),
         'Provide either itemCount or stopsBuilder',
       ),
       assert(
         itemCount == null || itemCount >= 2,
         'itemCount must be >= 2 when provided',
       );

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget Function(
    BuildContext context,
    ScrubState state,
    ValueChanged<int> select,
  )
  builder;
  final int? itemCount;
  final List<double> Function(Size size)? stopsBuilder;
  final Axis axis;

  /// Optional external position (e.g. from a `PageController`) tracked when idle.
  final double? externalPosition;

  /// Called once per newly crossed stop during drag or flick. Defaults to
  /// `HapticFeedback.lightImpact`.
  final VoidCallback? onStopCrossed;
  final bool enabled;
  final double detentRadiusPx;
  final double detentStrength;
  final double commitThreshold;
  final double flickVelocity;
  final double flickProjectionSeconds;

  @override
  State<ScrubGesture> createState() => _ScrubGestureState();
}

class _ScrubGestureState extends State<ScrubGesture> {
  late final ValueNotifier<ScrubState> _state;
  ScrubSession? _session;
  double _downAxisPx = 0.0;
  int _committedIndex = 0;

  double get _idlePosition =>
      widget.externalPosition ?? widget.selectedIndex.toDouble();

  @override
  void initState() {
    super.initState();
    _committedIndex = widget.selectedIndex;
    _state = ValueNotifier<ScrubState>(
      ScrubState(position: _idlePosition, isDragging: false),
    );
  }

  @override
  void didUpdateWidget(covariant ScrubGesture oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_state.value.isDragging) {
      _committedIndex = widget.selectedIndex;
      final next = ScrubState(position: _idlePosition, isDragging: false);
      if (_state.value != next) {
        _state.value = next;
      }
    }
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  void _notifyStopCrossed() {
    final cb = widget.onStopCrossed;
    if (cb != null) {
      cb();
    } else {
      unawaited(HapticFeedback.lightImpact());
    }
  }

  void _select(int index) {
    _committedIndex = index;
    _state.value = ScrubState(position: index.toDouble(), isDragging: false);
    widget.onSelected(index);
  }

  List<double> _resolveStops(Size size) {
    if (widget.stopsBuilder != null) {
      return widget.stopsBuilder!(size);
    }
    final count = widget.itemCount!;
    final extent = widget.axis == Axis.horizontal ? size.width : size.height;
    final segment = extent / count;
    return List<double>.generate(
      count,
      (i) => segment * (i + 0.5),
      growable: false,
    );
  }

  double _axisCoord(Offset localPosition) =>
      widget.axis == Axis.horizontal ? localPosition.dx : localPosition.dy;

  void _handleDragDown(DragDownDetails details) {
    _downAxisPx = _axisCoord(details.localPosition);
  }

  void _handleDragStart(Size size) {
    final stops = _resolveStops(size);
    if (stops.length < 2) return;
    final physics = ScrubPhysics(
      stops: stops,
      detentRadiusPx: widget.detentRadiusPx,
      detentStrength: widget.detentStrength,
      commitThreshold: widget.commitThreshold,
      flickVelocity: widget.flickVelocity,
      flickProjectionSeconds: widget.flickProjectionSeconds,
    );
    _committedIndex = widget.selectedIndex.clamp(0, physics.maxIndex);
    _session = physics.startSession(
      initialIndex: _committedIndex,
      startPx: _downAxisPx,
    );
    _state.value = ScrubState(
      position: _committedIndex.toDouble(),
      isDragging: true,
    );
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    final session = _session;
    if (session == null) return;
    final update = session.update(_axisCoord(details.localPosition));
    for (var i = 0; i < update.crossedStops.length; i++) {
      _notifyStopCrossed();
    }
    _state.value = ScrubState(position: update.visualIndex, isDragging: true);
    if (update.committedIndex != _committedIndex) {
      _committedIndex = update.committedIndex;
      widget.onSelected(update.committedIndex);
    }
  }

  void _handleDragEnd(DragEndDetails details) {
    final session = _session;
    _session = null;
    if (session == null) return;
    final target = session.end(details.primaryVelocity ?? 0.0);
    _state.value = ScrubState(position: target.toDouble(), isDragging: false);
    if (target != _committedIndex) {
      _committedIndex = target;
      _notifyStopCrossed();
      widget.onSelected(target);
    } else if (widget.externalPosition != null) {
      _state.value = ScrubState(
        position: widget.externalPosition!,
        isDragging: false,
      );
    }
  }

  void _handleDragCancel() {
    final session = _session;
    _session = null;
    final restored = session?.cancel() ?? _committedIndex;
    _committedIndex = restored;
    _state.value = ScrubState(position: _idlePosition, isDragging: false);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final child = ValueListenableBuilder<ScrubState>(
          valueListenable: _state,
          builder: (context, state, _) => widget.builder(context, state, _select),
        );

        if (!widget.enabled) return child;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragDown: widget.axis == Axis.horizontal
              ? _handleDragDown
              : null,
          onHorizontalDragStart: widget.axis == Axis.horizontal
              ? (_) => _handleDragStart(size)
              : null,
          onHorizontalDragUpdate: widget.axis == Axis.horizontal
              ? _handleDragUpdate
              : null,
          onHorizontalDragEnd: widget.axis == Axis.horizontal
              ? _handleDragEnd
              : null,
          onHorizontalDragCancel: widget.axis == Axis.horizontal
              ? _handleDragCancel
              : null,
          onVerticalDragDown: widget.axis == Axis.vertical
              ? _handleDragDown
              : null,
          onVerticalDragStart: widget.axis == Axis.vertical
              ? (_) => _handleDragStart(size)
              : null,
          onVerticalDragUpdate: widget.axis == Axis.vertical
              ? _handleDragUpdate
              : null,
          onVerticalDragEnd: widget.axis == Axis.vertical
              ? _handleDragEnd
              : null,
          onVerticalDragCancel: widget.axis == Axis.vertical
              ? _handleDragCancel
              : null,
          child: child,
        );
      },
    );
  }
}
