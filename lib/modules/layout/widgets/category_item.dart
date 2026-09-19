import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/core/utils/firestore_services.dart';
import 'package:event_app_c16_sat/models/event_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';

class CategoryItem extends StatelessWidget {
  final EventData eventData;
  final VoidCallback? onTap;


  const CategoryItem({super.key, required this.eventData,this.onTap});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10),
        height: 180,
        decoration: BoxDecoration(
          border: Border.all(color: ColorPallet.primaryColor),
          borderRadius: BorderRadius.circular(8.0),
          image: DecorationImage(
            image: AssetImage(eventData.imageUrl),
            fit: BoxFit.cover,
          ),
          color: ColorPallet.primaryColor,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: ColorPallet.secondaryColor,
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                DateFormat('dd MMM').format(eventData.selectedDate!),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: ColorPallet.primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                  letterSpacing: 0,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 45,
              decoration: BoxDecoration(
                color: ColorPallet.secondaryColor,
                borderRadius: BorderRadius.circular(2),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    eventData.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                      letterSpacing: 0,
                    ),
                  ),

                  SizedBox(width: 10),
                  Bounceable(
                    onTap: () async {
                      eventData.isFavourite =
                          !eventData.isFavourite; // <-- toggle القيمة
                      EasyLoading.show();

                      await FirestoreServices.updateEvent(eventData);

                      EasyLoading.dismiss();
                    },
                    child: Icon(
                      eventData.isFavourite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: ColorPallet.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
