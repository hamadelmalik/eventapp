import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class CustomTextFormFiled extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final Widget? prefixIcon;
  final bool isPassword;
  final int? maxLine;
  final String? Function(String?)? validator;

  const CustomTextFormFiled({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.controller,
    this.isPassword = false,
    this.maxLine,
    this.validator,
  });

  @override
  State<CustomTextFormFiled> createState() => _CustomTextFormFiledState();
}

class _CustomTextFormFiledState extends State<CustomTextFormFiled> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return TextFormField(
        controller: widget.controller,
        maxLines: widget.maxLine ?? 1,
        validator: widget.validator,
        obscureText: widget.isPassword ? obscureText : false,
        obscuringCharacter: "*",
        cursorColor: ColorPallet.primaryColor,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: ColorPallet.textFormFiledBorderColor,
        ),

        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: BorderSide(color: ColorPallet.textFormFiledBorderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: BorderSide(color: ColorPallet.textFormFiledBorderColor),

          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: BorderSide(color: Colors.red),
          ),

            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.isPassword
                ? Bounceable(
              onTap: () {
                setState(() {
                  obscureText = !obscureText;
                });
              },
              child: Icon(
                obscureText ? Icons.visibility : Icons.visibility_off,
              ),
            )
                : null,
            hintText: widget.hintText,
            hintStyle: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: ColorPallet.textFormFiledBorderColor,
            ),
          ),
        );
    }
}
