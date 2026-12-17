import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:prism_ui/common_button.dart';
import 'package:prism_ui/metrics.dart';
import 'package:prism_ui/theme_data.dart';

class MinFilledButtonTheme extends StatelessWidget {
  final Widget child;

  const MinFilledButtonTheme({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ButtonTheme.merge(
      data: const ButtonThemeData(
        filled: ButtonStyle(
          minimumSize: Size(56, 32),
          padding: EdgeInsets.symmetric(horizontal: 8),
          tapTargetSize: TapTargetSize.shrinkWrap,
        ),
      ),
      child: child,
    );
  }
}

class MinIconButtonTheme extends StatelessWidget {
  final Widget child;

  const MinIconButtonTheme({super.key, required this.child});

  static const _padding = 4.0;
  static const _minimum = 32.0;

  static double _glyphSizeOf(BuildContext context) => 20.ap(context);

  /// What a button under this theme leaves beside its glyph: the minimum
  /// size, or the padding once the glyph outgrows it.
  static double edgeInsetOf(BuildContext context) {
    final glyph = _glyphSizeOf(context);
    return (math.max(_minimum, glyph + 2 * _padding) - glyph) / 2;
  }

  @override
  Widget build(BuildContext context) {
    return ButtonTheme.merge(
      data: ButtonThemeData(
        icon: ButtonStyle(
          minimumSize: const Size.square(_minimum),
          padding: const EdgeInsets.symmetric(horizontal: _padding),
          tapTargetSize: TapTargetSize.shrinkWrap,
          iconSize: _glyphSizeOf(context),
        ),
      ),
      child: child,
    );
  }
}
