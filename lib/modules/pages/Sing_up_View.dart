import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/core/widegts/custom_bottom_widget.dart';
import 'package:event_app_c16_sat/core/widegts/custom_text_form_filed.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class SingUpView extends StatelessWidget {
  const SingUpView({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Assets.images.logo.image(
              width: MediaQuery.of(context).size.width * 0.3,
              height: MediaQuery.of(context).size.height * 0.25,
            ),
            SizedBox(height: 24),
            CustomTextFormFiled(
              hintText: "Name",
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Assets.icons.userIcon.image(height: 22),
              ),
            ),
            SizedBox(height: 24),
            CustomTextFormFiled(
              hintText: "Email",
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Assets.icons.mailIcon.image(width: 16),
              ),
            ),
            SizedBox(height: 24),
            CustomTextFormFiled(
              hintText: "Password",
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Assets.icons.passIcon.image(height: 22),
              ),
            ),

            SizedBox(height: 16.0),
            CustomTextFormFiled(
              hintText: "Re Password",
              isPassword: true,
              prefixIcon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Assets.icons.passIcon.image(height: 22),
              ),
            ),
            SizedBox(height: 16.0),

            CustomBottomWidget(onPressed: () {}, buttonText: "Create Account"),
            SizedBox(height: 24),

            Row(
              spacing: 4,
              children: [
                Text(
                  "Already Have Account ?",
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Bounceable(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    " Login",
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: ColorPallet.primaryColor,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: ColorPallet.primaryColor,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
