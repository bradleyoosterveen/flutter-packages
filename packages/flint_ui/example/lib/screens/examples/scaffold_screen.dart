import 'package:flint_ui/flint_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

enum ScaffoldScreenVariant {
  a,
  b,
  c,
  d,
  e,
}

class ScaffoldScreen extends StatelessWidget {
  const ScaffoldScreen({required this.variant, super.key});

  final ScaffoldScreenVariant variant;

  static Future<dynamic> push(
    BuildContext context,
    ScaffoldScreenVariant variant,
  ) => Navigator.of(context).push(
    MaterialPageRoute(builder: (context) => ScaffoldScreen(variant: variant)),
  );

  @override
  Widget build(BuildContext context) => switch (variant) {
    .a => FlintUiScaffold(
      body: Center(
        child: FlintUiText(
          'FlintUi',
          style: (_) => context.themeData.textStyles.displayLarge,
        ),
      ),
    ),
    .b => FlintUiScaffold(
      header: _header(context),
      body: Center(
        child: FlintUiText(
          'FlintUi',
          style: (_) => context.themeData.textStyles.displayLarge,
        ),
      ),
      footer: _footer(context),
    ),
    .c => _centeredListWithHeaderAndFooter(4),
    .d => _centeredListWithHeaderAndFooter(128),
    .e => FlintUiScaffold(
      header: _header(context),
      body: FlintUiScaffold(
        options: FlintUiScaffoldOptions(
          nested: true,
        ),
        body: Center(
          child: Center(child: _listViewBuilder(128)),
        ),
        footer: FlintUiActionBar(
          actions: [
            FlintUiButton(
              child: FlintUiText('Continue'),
            ),
          ],
        ),
      ),
      footer: _footer(context),
    ),
  };

  Widget _centeredListWithHeaderAndFooter(int length) => Builder(
    builder: (context) => FlintUiScaffold(
      options: FlintUiScaffoldOptions(
        scrollable: false,
      ),
      header: _header(context),
      body: Center(child: _listViewBuilder(length)),
      footer: _footer(context),
    ),
  );

  List<Widget> _listItems(BuildContext context, int length) => List.generate(
    length,
    (i) => FlintUiCard(child: FlintUiText("Item #${i + 1}")),
  );

  Widget _listViewBuilder(int length) => Builder(
    builder: (context) {
      final items = _listItems(context, length).separated(
        FlintUiGap.column(context.themeData.spacing.sm),
      );

      return ListView.builder(
        padding: FlintUiScaffoldPage.buildPadding(context),
        itemCount: items.length,
        itemBuilder: (context, i) => items[i],
      );
    },
  );

  Widget _header(BuildContext context) => FlintUiAppBar(
    titleText: 'FlintUiScaffold',
    onGoBack: Navigator.of(context).pop,
  );

  Widget _footer(BuildContext context) => Builder(
    builder: (context) {
      var index = 0;

      return StatefulBuilder(
        builder: (context, setState) => FlintUiBottomNavigationBar(
          items: [
            FlintUiBottomNavigationBarItem(
              isActive: index == 0,
              onPressed: () => setState(() => index = 0),
              child: FlintUiFlex.column(
                children: [
                  FlintUiIcon(PhosphorIcons.house()),
                  FlintUiText('Home'),
                ],
              ),
            ),
            FlintUiBottomNavigationBarItem(
              isActive: index == 1,
              onPressed: () => setState(() => index = 1),
              child: FlintUiFlex.column(
                children: [
                  FlintUiIcon(PhosphorIcons.books()),
                  FlintUiText('Library'),
                ],
              ),
            ),
            FlintUiBottomNavigationBarItem(
              isActive: index == 2,
              onPressed: () => setState(() => index = 2),
              child: FlintUiFlex.column(
                children: [
                  FlintUiIcon(PhosphorIcons.magnifyingGlass()),
                  FlintUiText('Search'),
                ],
              ),
            ),
            FlintUiBottomNavigationBarItem(
              isActive: index == 3,
              onPressed: () => setState(() => index = 3),
              child: FlintUiFlex.column(
                children: [
                  FlintUiIcon(PhosphorIcons.user()),
                  FlintUiText('Profile'),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
