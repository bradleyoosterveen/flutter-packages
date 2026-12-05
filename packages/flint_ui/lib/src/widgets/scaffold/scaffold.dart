import 'package:flint_ui/flint_ui.dart';
import 'package:material_ui/material_ui.dart';

part 'scaffold.style.dart';

class FlintUiScaffoldOptions({
  final bool scrollable = false,
  final bool nested = false,
});

class FlintUiScaffold extends StatelessWidget {
  static FlintUiScaffoldStyle _defaultStyleBuilder(FlintUiScaffoldStyle style) => style;

  const FlintUiScaffold({
    required this.body,
    this.header,
    this.footer,
    this.background,
    this.style = _defaultStyleBuilder,
    this.options,
    super.key,
  });

  final Widget body;
  final Widget? header;
  final Widget? footer;
  final Widget? background;
  final FlintUiScaffoldStyle Function(FlintUiScaffoldStyle style) style;
  final FlintUiScaffoldOptions? options;

  FlintUiScaffoldOptions get _options => options ?? FlintUiScaffoldOptions();

  @override
  Widget build(BuildContext context) {
    final headerWidget = header;
    final bodyWidget = body;
    final footerWidget = footer;
    final backgroundWidget = background;

    final resolvedStyle = style(DefaultFlintUiScaffoldStyle.of(context));

    return Scaffold(
      backgroundColor: resolvedStyle.overlayBackgroundColor.color,
      resizeToAvoidBottomInset: false,
      body: ClipPath(
        child: Stack(
          children: [
            if (backgroundWidget != null) ...[
              Positioned.fill(child: backgroundWidget),
            ],
            Positioned.fill(
              child: FlintUiFlex.column(
                crossAxisAlignment: .stretch,
                mainAxisSize: .max,
                children: [
                  if (headerWidget != null) ...[
                    Visibility.maintain(
                      visible: false,
                      child: _buildEndCap(child: headerWidget, isTop: true, resolvedStyle: resolvedStyle),
                    ),
                  ],
                  Expanded(
                    child: Container(
                      clipBehavior: .antiAlias,
                      decoration: BoxDecoration(
                        color: resolvedStyle.backgroundColor.color,
                        borderRadius: BorderRadius.circular(
                          resolvedStyle.bodyBorderRadius,
                        ),
                      ),
                      child: switch (_options.scrollable) {
                        true => SingleChildScrollView(
                          clipBehavior: .none,
                          child: bodyWidget,
                        ),
                        false => bodyWidget,
                      },
                    ),
                  ),
                  if (footerWidget != null) ...[
                    Visibility.maintain(
                      visible: false,
                      child: _buildEndCap(child: footerWidget, isTop: false, resolvedStyle: resolvedStyle),
                    ),
                  ],
                ],
              ),
            ),
            if (headerWidget != null) ...[
              Align(
                alignment: .topCenter,
                child: _buildEndCap(child: headerWidget, isTop: true, resolvedStyle: resolvedStyle),
              ),
            ],
            if (footerWidget != null) ...[
              Align(
                alignment: .bottomCenter,
                child: _buildEndCap(child: footerWidget, isTop: false, resolvedStyle: resolvedStyle),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEndCap({
    required Widget child,
    required bool isTop,
    required FlintUiScaffoldStyle resolvedStyle,
  }) {
    final content = Column(mainAxisSize: .min, children: [child]);

    if (!_options.nested) {
      return SafeArea(
        top: isTop,
        bottom: !isTop,
        child: content,
      );
    }
    return content;
  }
}
