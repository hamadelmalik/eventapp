import 'package:event_app_c16_sat/core/route/page_routes_name.dart';
import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/core/utils/firestore_services.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:event_app_c16_sat/models/category_model.dart';
import 'package:event_app_c16_sat/models/event_data.dart';
import 'package:event_app_c16_sat/modules/layout/widgets/category_item.dart';
import 'package:event_app_c16_sat/modules/layout/widgets/tabar_item.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<CategoryData> categoryList = [
      CategoryData(
        id: "Sport",
        name: "Sport",
        icn: Assets.icons.soprtIcn.path,
        image: Assets.images.sport.path,
      ),
      CategoryData(
        id: "BrithDay",
        name: "BrithDay",
        icn: Assets.icons.birthdayIcn.path,
        image: Assets.images.brithdayImg.path,
      ),
      CategoryData(
        id: "Book_club",
        name: "Book club",
        icn: Assets.icons.bookClupIcn.path,
        image: Assets.images.bookClubImg.path,
      ),
      CategoryData(
        id: "Dating",
        name: "Dating",
        icn: Assets.icons.soprtIcn.path,
        image: Assets.images.exhiImg.path,
      ),
    ];

    final ThemeData theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        //crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            //  padding: EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: ColorPallet.primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome Back ✨",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "Hamad Elmalik",
                              style: theme.textTheme.headlineLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 24,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Assets.icons.unselectedLocation.image(
                                  height: 26,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Cairo , Egypt",
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(
                          Icons.light_mode_outlined,
                          size: 40,
                          color: Colors.white,
                        ),
                        SizedBox(width: 10),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                          ),
                          child: Text(
                            "EN",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: ColorPallet.primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  DefaultTabController(
                    length: categoryList.length,
                    child: TabBar(
                      tabAlignment: TabAlignment.start,
                      isScrollable: true,
                      dividerColor: ColorPallet.primaryColor,
                      dividerHeight: 0,
                      onTap: (int index) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                      labelPadding: EdgeInsets.symmetric(horizontal: 4),
                      tabs: categoryList.map((CategoryData element) {
                        return TabBarItem(
                          categoryData: element,
                          isSelected:
                              _currentIndex == categoryList.indexOf(element),
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          StreamBuilder(
            stream: FirestoreServices.getStreamOfEvent(
              categoryList[_currentIndex].id,
            ),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              }
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(
                    color: ColorPallet.primaryColor,
                  ),
                );
              }
              List<EventData> eventList = snapshot.data!.docs.map((e) {
                return e.data();
              }).toList();
              ////////////
              return ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemBuilder: (context, index) {
                  return CategoryItem(
                    eventData: eventList[index],
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pushNamed(PageRouteName.eventDetailsView);

                    },
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemCount:
                    eventList.length, // أو eventList.length لو عايز الـ events
              );
            },
          ),

          ///////////

          // FutureBuilder<List<EventData>>(
          //    future: FirestoreServices.getAllEvens(),
          //    builder: (context, snapshot) {
          //      if (snapshot.hasError) {
          //        return Text(snapshot.error.toString());
          //      }
          //      if (snapshot.connectionState == ConnectionState.waiting) {
          //        return Center(
          //          child: CircularProgressIndicator(
          //            color: ColorPallet.primaryColor,
          //          ),
          //        );
          //      }
          //
          //      List<EventData> eventList = snapshot.data ?? [];
          //
          //      return ListView.separated(
          //        shrinkWrap: true,
          //        physics: NeverScrollableScrollPhysics(),
          //        padding: EdgeInsets.symmetric(horizontal: 20),
          //        itemBuilder: (context, index) {
          //          return CategoryItem(eventData: eventList[index]);
          //        },
          //        separatorBuilder: (context, index) => SizedBox(height: 10),
          //        itemCount:
          //            eventList.length, // أو eventList.length لو عايز الـ events
          //      );
          //    },
          //  ),
        ],
      ),
    );
  }
}
