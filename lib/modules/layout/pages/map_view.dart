import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:flutter/material.dart';
class Mapview extends StatelessWidget {
  const Mapview({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Text(
      "Maps ",
      style: theme.textTheme.bodyLarge?.copyWith(
        color: ColorPallet.primaryColor,
      ),
    );
  }
}
