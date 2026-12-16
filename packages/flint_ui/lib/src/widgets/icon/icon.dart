import 'package:flint_ui/flint_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

part 'icon.style.dart';

typedef FlintUiIconStyleBuilder = FlintUiIconStyle Function(FlintUiIconStyle style);

/// Source: https://lucide.dev/
class FlintUiIcon extends StatelessWidget {
  static FlintUiIconStyle _defaultStyleBuilder(FlintUiIconStyle style) => style;

  const FlintUiIcon(
    this.iconData, {
    this.style = _defaultStyleBuilder,
    super.key,
  });

  final IconData iconData;
  final FlintUiIconStyleBuilder style;

  @override
  Widget build(BuildContext context) {
    final resolvedStyle = style(DefaultFlintUiIconStyle.of(context));

    return PhosphorIcon(
      iconData,
      color: resolvedStyle.color.color,
      size: resolvedStyle.size,
    );
  }
}
