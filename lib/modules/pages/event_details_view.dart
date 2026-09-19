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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 10, top: 20),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 190,
                padding: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: ColorPallet.primaryColor),
                  image: DecorationImage(
                    image: AssetImage(Assets.images.sport.path),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "We Are Going To Play Football",
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: ColorPallet.primaryColor,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 62,
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: ColorPallet.primaryColor),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: ColorPallet.primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset(
                        Assets.icons.calendarDays.path,

                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 20),
                    Text(
                      "21 November 2024 ",
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 20,
                        color: ColorPallet.primaryColor,
                      ),
                    ),
                    Spacer(),
                    SizedBox(width: 20),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Container(
                height: 62,
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: ColorPallet.primaryColor),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: ColorPallet.primaryColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset(
                        Assets.icons.locIcn.path,
                        width: 32,
                        height: 32,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 20),
                    Text(
                      "Cairo , Egypt",
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 20,
                        color: ColorPallet.primaryColor,
                      ),
                    ),
                    Spacer(),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 280,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: ColorPallet.primaryColor),
                ),
                child: Image.asset(
                  Assets.images.locationimg.path,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Description",
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: ColorPallet.primaryColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "  Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus"
                  "a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et."
                  " At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada "
                  "nisi quis  feugiat. ",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.black87,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
