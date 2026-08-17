import 'package:flutter/material.dart';

class AppImage extends StatelessWidget {
  const AppImage(
    this.asset, {
    super.key,
    this.width,
    this.height,
    this.fit,
    this.opacity,
    this.color,
    this.alignment,
    this.filterQuality,
  });

  final String asset;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final Animation<double>? opacity;
  final Color? color;
  final AlignmentGeometry? alignment;
  final FilterQuality? filterQuality;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: width,
      height: height,
      fit: fit,
      opacity: opacity,
      color: color,
      alignment: alignment ?? Alignment.center,
      filterQuality: filterQuality ?? FilterQuality.low,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded) return child;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 100),
          child: frame == null
              ? _ShimmerPlaceholder(width: width, height: height)
              : child,
        );
      },
    );
  }
}

class _ShimmerPlaceholder extends StatefulWidget {
  const _ShimmerPlaceholder({this.width, this.height});

  final double? width;
  final double? height;

  @override
  State<_ShimmerPlaceholder> createState() => _ShimmerPlaceholderState();
}

class _ShimmerPlaceholderState extends State<_ShimmerPlaceholder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2000),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final base = scheme.shadow.withValues(alpha: 0.2);
    final highlight = scheme.shadow.withValues(alpha: 0.5);
    return LayoutBuilder(
      builder: (context, constraints) {
        final unboundedH = constraints.maxHeight == double.infinity;
        final unboundedW = constraints.maxWidth == double.infinity;
        final w =
            widget.width ?? (unboundedW ? (widget.height ?? 240) : constraints.maxWidth);
        final h = widget.height ??
            (unboundedH ? (widget.width ?? 240) : constraints.maxHeight);
        return Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: base,
            borderRadius: BorderRadius.circular(10),
          ),
          clipBehavior: Clip.antiAlias,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(-w + _controller.value * w, 0),
                child: SizedBox(
                  width: w * 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [base, highlight, base, highlight, base],
                        stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
