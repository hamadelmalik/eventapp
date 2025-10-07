import 'package:event_app_c16_sat/core/widegts/custom_bottom_widget.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Forget Password")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Assets.images.forgetPass.image(),
            SizedBox(height: 24),
            CustomBottomWidget(onPressed: () {}, buttonText: "Reset Password"),
          ],
        ),
      ),
    );
  }
}
