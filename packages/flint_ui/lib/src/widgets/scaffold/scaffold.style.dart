part of 'scaffold.dart';

class DefaultFlintUiScaffoldStyle extends InheritedWidget {
  const DefaultFlintUiScaffoldStyle({
    super.key,
    required this.style,
    required super.child,
  });

  final FlintUiScaffoldStyle style;

  static FlintUiScaffoldStyle of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DefaultFlintUiScaffoldStyle>()?.style ??
      context.themeData.scaffoldStyles.primary;

  @override
  bool updateShouldNotify(covariant DefaultFlintUiScaffoldStyle oldWidget) => !(style == oldWidget.style);
}

class FlintUiScaffoldStyle({
  required final FlintUiColor backgroundColor,
  required final FlintUiColor overlayBackgroundColor,
  required final double bodyBorderRadius,
}) {
  FlintUiScaffoldStyle copyWith({
    FlintUiColor? backgroundColor,
    FlintUiColor? overlayBackgroundColor,
    double? bodyBorderRadius,
  }) => FlintUiScaffoldStyle(
    backgroundColor: backgroundColor ?? this.backgroundColor,
    overlayBackgroundColor: overlayBackgroundColor ?? this.overlayBackgroundColor,
    bodyBorderRadius: bodyBorderRadius ?? this.bodyBorderRadius,
  );
}

class FlintUiScaffoldStyles({
  required final FlintUiScaffoldStyle primary,
});
