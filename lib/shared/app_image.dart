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
    duration: const Duration(milliseconds: 1500),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final unboundedH = constraints.maxHeight == double.infinity;
        final unboundedW = constraints.maxWidth == double.infinity;
        return Container(
          width: widget.width ?? (unboundedW ? (widget.height ?? 240) : null),
          height: widget.height ?? (unboundedH ? (widget.width ?? 240) : null),
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          clipBehavior: Clip.antiAlias,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final t = _controller.value;
              return ShaderMask(
                blendMode: BlendMode.srcATop,
                shaderCallback: (bounds) => LinearGradient(
                  begin: Alignment(-1.5 + 3 * t, 0),
                  // begin: Alignment(-1.5 + 3 * t, 0),
                  // end: Alignment(-0.5 + 3 * t, 0),
                  end: Alignment(-0.5 + 3 * t, 0),
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    scheme.primary.withValues(alpha: 0.2),
                  ],
                  stops: const [0.3, 0.5, 0.7],
                ).createShader(bounds),
                child: child,
              );
            },
            child: const SizedBox.expand(),
          ),
        );
      },
    );
  }
}
