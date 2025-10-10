import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:event_app_c16_sat/l10n/app_localizations.dart';
import 'package:event_app_c16_sat/modules/app_manager/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  List<String> languageList = ["English", "عربى"];
  List<String> themeList = ["Light", "Dark"];

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    final ThemeData theme = Theme.of(context);
    final provider =Provider.of<AppProvider>(context);



    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SafeArea(
            child: Container(
              height: MediaQuery.of(context).size.height * 0.2,
              width: double.infinity,
              padding: EdgeInsets.only(left: 10, right: 10, top: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(80.0),
                ),
                color: ColorPallet.primaryColor,
              ),
              child: Row(
                children: [
                  Assets.images.routelogo.image(height: 124),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hamad Elmalik",
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: provider.isDark() ? Colors.white :Colors.black,
                          ),
                        ),
                        Text(
                          "Hamadelmalik@gmail.com",
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: 15,
                            color: provider.isDark() ? Colors.white :Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            local.language,
            style: theme.textTheme.titleLarge?.copyWith(
              color:provider.isDark() ? Colors.white :Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.w700,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomDropdown<String>(
              hintText: 'Select language',
              items: languageList,

              initialItem: languageList[0],

              decoration: CustomDropdownDecoration(
                listItemStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: ColorPallet.primaryColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                headerStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: ColorPallet.primaryColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                closedFillColor: Colors.transparent,
                closedSuffixIcon: Icon(Icons.arrow_drop_down_rounded),
                closedBorder: Border.all(color: ColorPallet.primaryColor),
              ),
              onChanged: (value) {
                provider.changeLanguage(
                  value == "English" ? "en" : "ar",
                );
              },
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              local.theme,
              style: theme.textTheme.titleLarge?.copyWith(
                color: provider.isDark() ? Colors.white :Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomDropdown<String>(
              hintText: 'Select Theme',
              items: themeList,
              initialItem: themeList[0],
              decoration: CustomDropdownDecoration(
                listItemStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: ColorPallet.primaryColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                headerStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: ColorPallet.primaryColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                closedFillColor: Colors.transparent,
                closedSuffixIcon: Icon(Icons.arrow_drop_down_rounded),
                closedBorder: Border.all(color: ColorPallet.primaryColor),
              ),
              onChanged: (value) {


                    provider.changeTheme(
                        value == "Light" ? ThemeMode.light : ThemeMode.dark);

                        },
            ),
          ),
          // Spacer(),
          SizedBox(height: 110),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            height: 80,
            //   width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: ColorPallet.bottomyColor,
            ),
            child: Row(
              spacing: 10,
              children: [
                Icon(Icons.login_outlined, color: Colors.white, size: 37),

                Text(
                  "Logout",
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
