import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/models/category_model.dart';
import 'package:flutter/material.dart';

class CreateTabBarItem extends StatelessWidget {
  final CategoryData categoryData;
  final bool isSelected;

  const CreateTabBarItem({
    super.key,
    required this.categoryData,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? ColorPallet.primaryColor :Colors.white   ,
        borderRadius: BorderRadius.circular(45),
        border: Border.all(color: Colors.white),
      ),
      child: Row(
        spacing: 8,
        children: [
          ImageIcon(
            AssetImage(categoryData.icn),
            color: isSelected ? Colors.white : ColorPallet.primaryColor ,
          ),
          Text(
            categoryData.name,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: isSelected ? Colors.white : ColorPallet.primaryColor ,
            ),
          ),
        ],
      ),
    );
  }
}
