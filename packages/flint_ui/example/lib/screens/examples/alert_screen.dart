import 'package:flint_ui/flint_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({super.key});

  static Future<dynamic> push(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (context) => AlertScreen()));

  @override
  Widget build(BuildContext context) => FlintUiScaffold(
    header: FlintUiAppBar(titleText: 'UiAlert', onGoBack: Navigator.of(context).pop),
    body: FlintUiFlex.column(
      divider: FlintUiGap.column(context.themeData.spacing.sm),
      children: [
        FlintUiAlert(
          title: 'New update available',
          body: 'Download the new update now through the settings page.',
          icon: FlintUiIcon(PhosphorIcons.info()),
          style: (_) => context.themeData.alertStyles.info,
        ),
        FlintUiAlert(
          title: 'Profile picture updated',
          icon: FlintUiIcon(PhosphorIcons.checkCircle()),
          style: (_) => context.themeData.alertStyles.success,
        ),
        FlintUiAlert(
          title: 'E-mail invalid',
          icon: FlintUiIcon(PhosphorIcons.warningCircle()),
          style: (_) => context.themeData.alertStyles.warning,
        ),
        FlintUiAlert(
          title: 'Too many sign in attempts',
          icon: FlintUiIcon(PhosphorIcons.xCircle()),
          style: (_) => context.themeData.alertStyles.error,
        ),
        FlintUiButton(
          child: FlintUiText('Trigger info alert'),
          onPressed: () {
            FlintUiAlertOverlayNotifier.of(context).add(
              title: 'New update available',
              icon: FlintUiIcon(PhosphorIcons.download()),
              style: context.themeData.alertStyles.info,
            );
          },
        ),
      ],
    ),
  );
}
