import 'package:event_app_c16_sat/core/route/page_routes_name.dart';
import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/core/widegts/custom_bottom_widget.dart';
import 'package:event_app_c16_sat/core/widegts/custom_text_form_filed.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class SingInView extends StatelessWidget {
  const SingInView({super.key});

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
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
                hintText: "Email",
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Assets.icons.mailIcon.image(height: 22),
                ),
              ),
          
              SizedBox(height: 16.0),
              CustomTextFormFiled(
                hintText: "Password",
                isPassword: true,
                maxLine: null,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Assets.icons.passIcon.image(height: 22),
                ),
              ),
              SizedBox(height: 16.0),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(PageRouteName.forgetPassword);
                  },
                  child: Text(
                    "Forget Password",
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: ColorPallet.primaryColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
              CustomBottomWidget(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    PageRouteName.layout,
                    (route) => false,
                  );
                },
                buttonText: "Login",
              ),
              SizedBox(height: 24),
          
              Row(
                spacing: 4,
                children: [
                  Text(
                    "Don’t Have Account?",
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Bounceable(
                    onTap: () {
                      Navigator.of(context).pushNamed(PageRouteName.singUp);
                    },
                    child: Text(
                      "Create Account",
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
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Divider(
                      color: ColorPallet.primaryColor,
                      endIndent: 20,
                      indent: 20,
                    ),
                  ),
                  Text(
                    "Or",
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: ColorPallet.primaryColor,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: ColorPallet.primaryColor,
                      endIndent: 20,
                      indent: 20,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              CustomBottomWidget(
                onPressed: () {
          
                },
          
                backGroundColor: Colors.transparent,
                buttonText: "Login With Google",
                child: Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Assets.icons.googleicon.image(),
                    Text(
                      "Login With Google",
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: ColorPallet.primaryColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
