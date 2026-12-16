import 'package:flint_ui/flint_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ListItemScreen extends StatelessWidget {
  const ListItemScreen({super.key});

  static Future<dynamic> push(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (context) => ListItemScreen()));

  @override
  Widget build(BuildContext context) => FlintUiScaffold(
    header: FlintUiAppBar(titleText: 'UiListItem', onGoBack: Navigator.of(context).pop),
    body: FlintUiFlex.column(
      divider: FlintUiGap.column(context.themeData.spacing.sm),
      crossAxisAlignment: .stretch,
      children: [
        FlintUiText('Note: All have been wrapped in a FlintUiCard for better visibility.').centered(),
        FlintUiCard(
          child: FlintUiListItem(
            title: FlintUiText('Simple List Item'),
          ),
        ),
        FlintUiCard(
          child: FlintUiListItem(
            title: FlintUiText('List Item with Subtitle'),
            subtitle: FlintUiText('This is a subtitle'),
          ),
        ),
        FlintUiCard(
          child: FlintUiListItem(
            prefix: FlintUiIcon(PhosphorIcons.caretRight()),
            title: FlintUiText('List Item with Prefix'),
          ),
        ),
        FlintUiCard(
          child: FlintUiListItem(
            title: FlintUiText('List Item with Suffix'),
            suffix: FlintUiIcon(PhosphorIcons.caretRight()),
          ),
        ),
        FlintUiCard(
          child: FlintUiListItem(
            prefix: FlintUiIcon(PhosphorIcons.user()),
            title: FlintUiText('List Item with Prefix and Suffix'),
            suffix: FlintUiIcon(PhosphorIcons.gear()),
          ),
        ),
        FlintUiCard(
          child: FlintUiListItem(
            prefix: FlintUiIcon(PhosphorIcons.dot()),
            title: FlintUiText('Complete List Item'),
            subtitle: FlintUiText('This has all properties set'),
            suffix: FlintUiIcon(PhosphorIcons.caretRight()),
          ),
        ),
        FlintUiCard(
          child: FlintUiFlex.column(
            divider: FlintUiGap.column(context.themeData.spacing.xs),
            children: [
              FlintUiListItem(
                prefix: FlintUiIcon(PhosphorIcons.dot()),
                title: FlintUiText('Item 1'),
                suffix: FlintUiIcon(PhosphorIcons.caretRight()),
              ),
              FlintUiListItem(
                prefix: FlintUiIcon(PhosphorIcons.dot()),
                title: FlintUiText('Item 2'),
                subtitle: FlintUiText('Additional info'),
                suffix: FlintUiIcon(PhosphorIcons.caretRight()),
              ),
              FlintUiListItem(
                prefix: FlintUiIcon(PhosphorIcons.dot()),
                title: FlintUiText('Item 3'),
                suffix: FlintUiIcon(PhosphorIcons.caretRight()),
              ),
            ],
          ),
        ),
        FlintUiCard(
          child: FlintUiListItem(
            prefix: Icon(Icons.star, color: Colors.amber),
            title: FlintUiText('Custom Widget Prefix'),
            subtitle: FlintUiText('Using Flutter Icon widget'),
            suffix: Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ),
      ],
    ),
  );
}
