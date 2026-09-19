import 'package:event_app_c16_sat/core/route/page_routes_name.dart';
import 'package:event_app_c16_sat/modules/create%20event/pages/create_event_view.dart';
import 'package:event_app_c16_sat/modules/layout/layout_view.dart';
import 'package:event_app_c16_sat/modules/pages/Sing_up_View.dart';
import 'package:event_app_c16_sat/modules/pages/event_details_view.dart';
import 'package:event_app_c16_sat/modules/pages/forget_password_view.dart';
import 'package:event_app_c16_sat/modules/pages/sing_in_view.dart';
import 'package:event_app_c16_sat/modules/splash/splash_view.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRouteName.initial:
        return MaterialPageRoute(
          builder: (BuildContext context) => const SplashView(),
          settings: settings,
        );
      case PageRouteName.signIn:
        return MaterialPageRoute(
          builder: (BuildContext context) => const SingInView(),
          settings: settings,
        );
      case PageRouteName.singUp:
        return MaterialPageRoute(
          builder: (BuildContext context) => const SingUpView(),
          settings: settings,
        );

      case PageRouteName.forgetPassword:
        return MaterialPageRoute(
          builder: (BuildContext context) => const ForgetPasswordView(),
          settings: settings,
        );
      case PageRouteName.layout:
        return MaterialPageRoute(
          builder: (BuildContext context) => const LayoutView(),
          settings: settings,
        );
      case PageRouteName.createView:
        return MaterialPageRoute(
          builder: (BuildContext context) => const CreateEventView(),
          settings: settings,
        );
      case PageRouteName.eventDetailsView:
        return MaterialPageRoute(
          builder: (BuildContext context) => const EventDetailsView(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (BuildContext context) => const SplashView(),
          settings: settings,
        );
    }
  }
}
