import 'package:event_app_c16_sat/core/servixes/snackbar_service.dart';
import 'package:event_app_c16_sat/core/theme/color_pallet.dart';
import 'package:event_app_c16_sat/core/utils/firestore_services.dart';
import 'package:event_app_c16_sat/core/validators/validators.dart';
import 'package:event_app_c16_sat/core/widegts/custom_bottom_widget.dart';
import 'package:event_app_c16_sat/core/widegts/custom_text_form_filed.dart';
import 'package:event_app_c16_sat/gen/assets.gen.dart';
import 'package:event_app_c16_sat/models/category_model.dart';
import 'package:event_app_c16_sat/models/event_data.dart';
import 'package:event_app_c16_sat/modules/create%20event/widgets/tab_bar_createevent_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';

class CreateEventView extends StatefulWidget {
  const CreateEventView({super.key});

  @override
  State<CreateEventView> createState() => _CreateEventViewState();
}

class _CreateEventViewState extends State<CreateEventView> {
  int selectedIndex = 0;
  DateTime? _selectedDate;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _eventTitleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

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
    // final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text("Create Event")),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomBottomWidget(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              if (_selectedDate == null) {
                SnackBarService.showErrorMessage("please  insert event title");

                return;
              }

              final EventData eventData = EventData(
                title: _eventTitleController.text,
                description: _descriptionController.text,
                categoryId: categoryList[selectedIndex].id,
                imageUrl: categoryList[selectedIndex].image,
                selectedDate: _selectedDate,
              );
              EasyLoading.show();

              FirestoreServices.addNewEvent(eventData);

              EasyLoading.dismiss();
            }
            Navigator.pop(context);
            SnackBarService.showSuccessMessage("Successfully inserted event");
          },

          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Add Event',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Container(
                  height: 230,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.0),
                    image: DecorationImage(
                      image: AssetImage(categoryList[selectedIndex].image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              DefaultTabController(
                length: categoryList.length,

                child: TabBar(
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  dividerHeight: 0,
                  // isScrollable: true,
                  onTap: (int index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  tabs: categoryList.map((element) {
                    return CreateTabBarItem(
                      categoryData: element,
                      isSelected:
                          selectedIndex == categoryList.indexOf(element),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  "Title",

                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.black,
                    fontSize: 18,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: CustomTextFormFiled(
                  controller: _eventTitleController,
                  prefixIcon: Icon(
                    Icons.edit_road_rounded,
                    color: Colors.black45,
                  ),
                  hintText: ("Event Title"),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return " Enter Event Title ";
                    }
                    return null;
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text("Description"),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: CustomTextFormFiled(
                  controller: _descriptionController,
                  hintText: ("Event Description"),
                  validator: (value) => AppValidators.requiredField(
                    value,
                    fieldName: " description  ",
                  ),
                  maxLine: 3,
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, size: 32, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      "Event Date",
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    Spacer(),
                    Bounceable(
                      onTap: () {
                        selectVentData();
                      },
                      child: Text(
                        _selectedDate != null
                            ? DateFormat('EEE,MMM d').format(_selectedDate!)
                            : "Choice Date",
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: ColorPallet.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 10)),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  "Location",

                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.black,
                    fontSize: 22,
                  ),
                ),
              ),

              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Container(
                  height: 62,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ColorPallet.primaryColor),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Row(
                      spacing: 10,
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
                        // SizedBox(width: 20),
                        Text(
                          "Choose Event Location",
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: 20,
                            color: ColorPallet.primaryColor,
                          ),
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios,
                          size: 32,
                          color: ColorPallet.primaryColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> selectVentData() async {
    DateTime? currentDate = (await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    ));
    setState(() {
      if (currentDate != null) {
        _selectedDate = currentDate;
      }
    });
  }
}
