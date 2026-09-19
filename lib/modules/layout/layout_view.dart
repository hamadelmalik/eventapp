import 'dart:developer';

import 'package:event_app_c16_sat/core/route/page_routes_name.dart';
import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:event_app_c16_sat/l10n/app_localizations.dart';
import 'package:event_app_c16_sat/modules/layout/pages/favourite_view.dart';
import 'package:event_app_c16_sat/modules/layout/pages/home_view.dart';
import 'package:event_app_c16_sat/modules/layout/pages/map_view.dart';
import 'package:event_app_c16_sat/modules/layout/pages/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  final List<Widget> _pages = [
    HomeView(),
    Mapview(),
    FavouriteView(),
    ProfileView(),
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    log('Localization is: $local');

    return Scaffold(
      floatingActionButton: Bounceable(
        onTap: () {
          Navigator.of(context).pushNamed(PageRouteName.createView);
        },
        child: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: 24,
            backgroundColor: ColorPallet.primaryColor,
            child: const Icon(Icons.add, color: Colors.white),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Assets.icons.unselectedHome.image(height: 26),
            activeIcon: Assets.icons.selectedHome.image(height: 26),
            label: local.home,
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.unselectedLocation.image(height: 26),
            activeIcon: Assets.icons.selectLocation.image(height: 26),
            label: local.maps,
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.unselectedFavourite.image(height: 26),
            activeIcon: Assets.icons.selectedFavourite.image(height: 26),
            label: local.favorites,
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.unselectedProfile.image(height: 26),
            activeIcon: Assets.icons.selectedProfile.image(height: 26),
            label: local.profile,
          ),
        ],
      ),
    );
  }
}
