import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:flutter/material.dart';

class CustomBottomWidget extends StatelessWidget {
  final VoidCallback onPressed;
  final String? buttonText;
  final Color? backGroundColor;
  final Color? textColor;
  final Widget? child;

  const CustomBottomWidget({
    super.key,
    required this.onPressed,
     this.buttonText,
    this.backGroundColor,
    this.textColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.symmetric(vertical: 15),
        backgroundColor: backGroundColor ?? ColorPallet.primaryColor,
        shape: RoundedRectangleBorder(

          borderRadius: BorderRadius.circular(16.0),
          side: BorderSide(color: ColorPallet.primaryColor)
        ),
      ),
      onPressed: onPressed ,
      child: child?? Text(
        buttonText!,
        style: theme.textTheme.titleLarge?.copyWith(
          color: textColor ?? Colors.white,
        ),
      ),
    );
  }
}
