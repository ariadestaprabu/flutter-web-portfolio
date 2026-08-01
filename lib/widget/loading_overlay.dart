import 'dart:ui';

import 'package:ariadesta/shared/shared_value.dart';
import 'package:flutter/material.dart';

class LoadingOverlay extends StatefulWidget {
  const LoadingOverlay({super.key});

  @override
  State<LoadingOverlay> createState() => _LoadingOverlayState();
}

class _LoadingOverlayState extends State<LoadingOverlay> {
  static const Duration minDuration = Duration(milliseconds: 1500);
  static const Duration fadeDuration = Duration(milliseconds: 600);

  final DateTime _start = DateTime.now();
  double _progress = 0;
  bool _fading = false;
  bool _removed = false;

  @override
  void initState() {
    super.initState();
    _loadAssets();
  }

  Future<void> _loadAssets() async {
    final total = listImagePaths.length;
    for (var i = 0; i < total; i++) {
      try {
        await precacheImage(AssetImage(listImagePaths[i]), context);
      } catch (_) {}
      if (!mounted) return;
      setState(() => _progress = (i + 1) / total);
    }

    final remaining = minDuration - DateTime.now().difference(_start);
    if (remaining > Duration.zero) {
      await Future<void>.delayed(remaining);
    }
    if (!mounted) return;

    setState(() => _fading = true);
    await Future<void>.delayed(fadeDuration);
    if (!mounted) return;
    setState(() => _removed = true);
  }

  @override
  Widget build(BuildContext context) {
    if (_removed) return const SizedBox.shrink();

    final theme = Theme.of(context);
    return IgnorePointer(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: AnimatedOpacity(
          opacity: _fading ? 0 : 1,
          duration: fadeDuration,
          curve: Curves.easeInOut,
          child: ColoredBox(
            color: theme.colorScheme.surface.withValues(alpha: 0.65),
            child: Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: _progress),
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOut,
                builder: (context, value, _) {
                  final percent = (value * 100).round();
                  return SizedBox(
                    width: 320,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '$percent%',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium!.copyWith(
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: value,
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(3),
                          color: theme.colorScheme.primary,
                          backgroundColor:
                              theme.colorScheme.surfaceContainerHighest,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
