import 'package:flint_ui/flint_ui.dart';
import 'package:flutter/widgets.dart';

enum FlintUiScaffoldPagePaddingDensity { none, compact }

class FlintUiScaffoldPageOptions({
  final FlintUiScaffoldPagePaddingDensity density = .compact,
});

class FlintUiScaffoldPage extends StatelessWidget {
  const FlintUiScaffoldPage({
    required this.child,
    this.options,
    super.key,
  });

  final Widget child;
  final FlintUiScaffoldPageOptions? options;

  FlintUiScaffoldPageOptions get _options => options ?? FlintUiScaffoldPageOptions();

  static EdgeInsets buildPadding(BuildContext context, [FlintUiScaffoldPageOptions? options]) => EdgeInsets.all(
    switch (options?.density ?? FlintUiScaffoldPageOptions().density) {
      .none => 0,
      .compact => context.themeData.spacing.sm,
    },
  );

  @override
  Widget build(BuildContext context) => Padding(
    padding: buildPadding(context, _options),
    child: child,
  );
}
