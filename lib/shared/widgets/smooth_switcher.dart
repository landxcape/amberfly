import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:amberfly/core/theme/app_motion.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Single-pass, single-controller animated content switcher.
///
/// Interpolates layout size and cross-fades outgoing/incoming children inside
/// one custom [RenderBox] — zero stacked `AnimatedSize` / `AnimatedSwitcher`
/// controllers or extra transition wrappers.
class SmoothSwitcher extends StatefulWidget {
  const SmoothSwitcher({
    super.key,
    required this.child,
    this.duration = AppMotion.spatial,
    this.alignment = Alignment.center,
    this.clipBehavior = Clip.hardEdge,
  });

  /// Keyed child to transition between.
  final Widget child;

  /// Total transition duration (size morph + cross-fade).
  final Duration duration;

  /// Alignment used when positioning children inside the interpolated box.
  final Alignment alignment;

  /// Clip applied during size interpolation so wider content never overflows.
  final Clip clipBehavior;

  @override
  State<SmoothSwitcher> createState() => _SmoothSwitcherState();
}

class _SmoothSwitcherState extends State<SmoothSwitcher>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this);
  Widget? _outgoing;
  late Widget _incoming = widget.child;
  Size? _fromSize;
  final GlobalKey _renderKey = GlobalKey();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant SmoothSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (Widget.canUpdate(oldWidget.child, widget.child)) {
      _incoming = widget.child;
      return;
    }

    final duration = AppMotion.durationFor(context, widget.duration);
    if (duration == Duration.zero) {
      _controller.stop();
      _controller.value = 1.0;
      _outgoing = null;
      _fromSize = null;
      _incoming = widget.child;
      return;
    }

    final renderObject = _renderKey.currentContext?.findRenderObject();
    _fromSize = renderObject is RenderBox && renderObject.hasSize
        ? renderObject.size
        : null;
    _outgoing = _incoming;
    _incoming = widget.child;
    _controller
      ..duration = duration
      ..forward(from: 0.0).whenComplete(() {
        if (!mounted) return;
        if (_controller.isCompleted && _outgoing != null) {
          setState(() {
            _outgoing = null;
            _fromSize = null;
          });
        }
      });
  }

  @override
  Widget build(BuildContext context) {
    return _SmoothSwitcherRenderWidget(
      key: _renderKey,
      animation: _controller,
      alignment: widget.alignment,
      clipBehavior: widget.clipBehavior,
      fromSize: _fromSize,
      children: [
        ?_outgoing,
        _incoming,
      ],
    );
  }
}

class _SmoothSwitcherRenderWidget extends MultiChildRenderObjectWidget {
  const _SmoothSwitcherRenderWidget({
    super.key,
    required this.animation,
    required this.alignment,
    required this.clipBehavior,
    required this.fromSize,
    required super.children,
  });

  final Animation<double> animation;
  final Alignment alignment;
  final Clip clipBehavior;
  final Size? fromSize;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderSmoothSwitcher(
      animation: animation,
      alignment: alignment,
      clipBehavior: clipBehavior,
      fromSize: fromSize,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant _RenderSmoothSwitcher renderObject,
  ) {
    renderObject
      ..animation = animation
      ..alignment = alignment
      ..clipBehavior = clipBehavior
      ..fromSize = fromSize;
  }
}

class _SmoothSwitcherParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderSmoothSwitcher extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _SmoothSwitcherParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _SmoothSwitcherParentData> {
  _RenderSmoothSwitcher({
    required this._animation,
    required this._alignment,
    required this._clipBehavior,
    required this._fromSize,
  });

  Animation<double> _animation;
  set animation(Animation<double> value) {
    if (_animation == value) return;
    if (attached) _animation.removeListener(_onTick);
    _animation = value;
    if (attached) _animation.addListener(_onTick);
    markNeedsLayout();
  }

  Alignment _alignment;
  set alignment(Alignment value) {
    if (_alignment == value) return;
    _alignment = value;
    markNeedsLayout();
  }

  Clip _clipBehavior;
  set clipBehavior(Clip value) {
    if (_clipBehavior == value) return;
    _clipBehavior = value;
    markNeedsPaint();
  }

  Size? _fromSize;
  set fromSize(Size? value) {
    if (_fromSize == value) return;
    _fromSize = value;
    markNeedsLayout();
  }

  Size _targetSize = Size.zero;

  double get _sizeT {
    if (childCount < 2) return 1.0;
    return AppMotion.springCurve.transform(_animation.value.clamp(0.0, 1.0));
  }

  void _onTick() {
    if (_fromSize != null && _fromSize != _targetSize) {
      markNeedsLayout();
    } else {
      markNeedsPaint();
    }
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _animation.addListener(_onTick);
  }

  @override
  void detach() {
    _animation.removeListener(_onTick);
    super.detach();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _SmoothSwitcherParentData) {
      child.parentData = _SmoothSwitcherParentData();
    }
  }

  @override
  void performLayout() {
    final incoming = lastChild;
    if (incoming == null) {
      size = constraints.smallest;
      return;
    }

    final outgoing = firstChild != incoming ? firstChild : null;
    incoming.layout(constraints, parentUsesSize: true);
    _targetSize = incoming.size;

    final t = _sizeT;
    if (outgoing != null) {
      outgoing.layout(constraints, parentUsesSize: true);
      final start = _fromSize ?? outgoing.size;
      size = constraints.constrain(
        Size(
          math.max(0.0, lerpDouble(start.width, _targetSize.width, t)!),
          math.max(0.0, lerpDouble(start.height, _targetSize.height, t)!),
        ),
      );
      final outData = outgoing.parentData! as _SmoothSwitcherParentData;
      outData.offset = _alignment.alongOffset(
        Offset(size.width - outgoing.size.width,
            size.height - outgoing.size.height),
      );
    } else {
      size = constraints.constrain(_targetSize);
    }

    final inData = incoming.parentData! as _SmoothSwitcherParentData;
    inData.offset = _alignment.alongOffset(
      Offset(size.width - incoming.size.width,
          size.height - incoming.size.height),
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final incoming = lastChild;
    if (incoming == null) return;
    final outgoing = firstChild != incoming ? firstChild : null;

    void paintChildren(PaintingContext ctx, Offset off) {
      if (outgoing != null) {
        final rawT = _animation.value.clamp(0.0, 1.0);
        // Staggered cross-fade prevents double-bright overlap on similar-width text.
        final outT = (rawT / 0.45).clamp(0.0, 1.0);
        final inT = ((rawT - 0.25) / 0.75).clamp(0.0, 1.0);
        final outEased = outT * outT;
        final inEased = AppMotion.enterCurve.transform(inT);
        final outAlpha = ((1.0 - outEased) * 255.0).round();
        final inAlpha = (inEased * 255.0).round();
        final outData = outgoing.parentData! as _SmoothSwitcherParentData;
        final inData = incoming.parentData! as _SmoothSwitcherParentData;

        final startW = _fromSize?.width ?? outgoing.size.width;
        final dw = _targetSize.width - startW;
        final isResizing = dw.abs() >= 4.0;
        final isExpanding = dw >= 0.0;

        void paintTransformed(
          RenderBox child,
          Offset baseOffset,
          int alpha,
          double scale,
          double dy,
        ) {
          if (alpha <= 0) return;
          final cx = child.size.width * 0.5;
          final cy = child.size.height * 0.5;
          final matrix = Matrix4.identity()
            ..translateByDouble(
              baseOffset.dx + cx,
              baseOffset.dy + cy + dy,
              0.0,
              1.0,
            )
            ..scaleByDouble(scale, scale, 1.0, 1.0)
            ..translateByDouble(-cx, -cy, 0.0, 1.0);
          ctx.pushTransform(
            needsCompositing,
            off,
            matrix,
            (c, o) => c.pushOpacity(
              o,
              alpha,
              (ic, io) => ic.paintChild(child, io),
            ),
          );
        }

        // Expanding: grow forward (0.90 -> 1.0). Contracting: tuck inward (1.0 -> 0.90 out, 1.06 -> 1.0 in).
        final outScale =
            isResizing ? lerpDouble(1.0, isExpanding ? 1.06 : 0.90, outEased)! : 1.0;
        final inScale =
            isResizing ? lerpDouble(isExpanding ? 0.90 : 1.06, 1.0, inEased)! : 1.0;
        final outDy = isResizing ? 0.0 : -6.0 * outEased;
        final inDy = isResizing ? 0.0 : 6.0 * (1.0 - inEased);

        paintTransformed(outgoing, outData.offset, outAlpha, outScale, outDy);
        paintTransformed(incoming, inData.offset, inAlpha, inScale, inDy);
      } else {
        final inData = incoming.parentData! as _SmoothSwitcherParentData;
        ctx.paintChild(incoming, off + inData.offset);
      }
    }

    if (_clipBehavior != Clip.none && outgoing != null) {
      context.pushClipRect(
        needsCompositing,
        offset,
        Offset.zero & size,
        paintChildren,
        clipBehavior: _clipBehavior,
      );
    } else {
      paintChildren(context, offset);
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final incoming = lastChild;
    if (incoming == null) return false;
    final inData = incoming.parentData! as _SmoothSwitcherParentData;
    return result.addWithPaintOffset(
      offset: inData.offset,
      position: position,
      hitTest: (result, transformed) =>
          incoming.hitTest(result, position: transformed),
    );
  }
}
