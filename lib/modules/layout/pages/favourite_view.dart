import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/core/utils/firestore_services.dart';
import 'package:event_app_c16_sat/core/widegts/custom_text_form_filed.dart';
import 'package:event_app_c16_sat/models/event_data.dart';
import 'package:event_app_c16_sat/modules/layout/widgets/category_item.dart';
import 'package:flutter/material.dart';

class FavouriteView extends StatelessWidget {
  const FavouriteView({super.key});

  @override
  Widget build(BuildContext context) {
    //final ThemeData theme = Theme.of(context);
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: CustomTextFormFiled(
              hintText: "Search For Event",
              prefixIcon: Icon(Icons.search),
            ),
          ),
          SizedBox(height: 20),

          StreamBuilder(
            stream: FirestoreServices.getFavouriteOfEvent(),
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
              return eventList.isEmpty
                  ? Text("No Favourite")
                  : ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      itemBuilder: (context, index) {
                        return CategoryItem(eventData: eventList[index]);
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10),
                      itemCount: eventList.length,
                    );
            },
          ),
        ],
      ),
    );
  }
}
