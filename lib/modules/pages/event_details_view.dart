import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class EventDetailsView extends StatelessWidget {
  const EventDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text("Event Details"),
            Spacer(), // يبعد النص عن الأيقونات
            Icon(Icons.edit),
            SizedBox(width: 20), // مسافة صغيرة بين الأيقونات
            Icon(Icons.delete, color: Colors.red),
          ],
        ),
      ),
      body: Column(
       mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Container(
              height: 190,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(color: ColorPallet.primaryColor),
                image: DecorationImage(
                  image: AssetImage(Assets.images.sport.path),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Text(
            "We Are Going To Play Football",
            style: theme.textTheme.titleLarge?.copyWith(
              color: ColorPallet.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
