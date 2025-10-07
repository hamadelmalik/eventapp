import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:event_app_c16_sat/models/category_model.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final CategoryData  categoryData;
  const CategoryItem({super.key,required this.categoryData});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.all(10),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        image: DecorationImage(
          image: AssetImage(Assets.images.newbrithday.path),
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
              "21 NOV",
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
                  "This is a Birthday Party ",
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
                Image(
                  height: 33,
                  width: 33,
                  color: ColorPallet.primaryColor,

                  image: AssetImage(Assets.icons.selectedFavourite.path),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
