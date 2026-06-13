import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:evently_final/ui/core/widgets/category_tab_bar.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded-purple_button.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded_container_with_stroke.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded_image.dart';
import 'package:evently_final/ui/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

import '../core/assets/images.dart';
class EditEvent extends StatefulWidget{
  static String routeName = 'edit event';
  @override
  State<EditEvent> createState() => _EditEventState();
}
List<String> eventCategoryImageLight = [
  AppImages.sportLight,
  AppImages.birthdayLight,
  AppImages.meetingLight,
  AppImages.gamingLight,
  AppImages.eatingLight,
  AppImages.holidayLight,
  AppImages.exhibitionLight,
  AppImages.workshopLight,
  AppImages.bookClubLight,
];
List<String> eventCategoryImageDark = [
  AppImages.sportDark,
  AppImages.birthdayDark,
  AppImages.meetingDark,
  AppImages.gamingDark,
  AppImages.eatingDark,
  AppImages.holidayDark,
  AppImages.exhibitionDark,
  AppImages.workshopDark,
  AppImages.bookClubDark,
];
int currentIndex = 0;
TextEditingController eventTitleController = TextEditingController();
TextEditingController eventDescriptionController = TextEditingController();
class _EditEventState extends State<EditEvent> {
  @override
  Widget build(BuildContext context) {
    eventTitleController.text = 'Reading Book Club';
    eventDescriptionController.text = 'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.';

    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              icon: Icon(
              Icons.arrow_back_outlined,
              color: Theme.of(context).primaryColor,
              size: 25,
            )),
            title: Text(
              getTranslations(context).edit_event,
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
          body: DefaultTabController(
            length: 9,
            initialIndex: 0,
            child: SingleChildScrollView(
              child: Form(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomRoundedImage(
                          imageName: Theme.of(context).brightness == Brightness.light ? eventCategoryImageDark[currentIndex]
                              : eventCategoryImageLight[currentIndex]
                      ),
                      SizedBox(height: 20,),
                      CategoryTabBar(
                        indicatorColor: Theme.of(context).primaryColor,
                        selectedTabColor: Theme.of(context).textTheme.titleSmall?.color,
                        onClick: (index){
                          setState(() {
                            currentIndex = index;
                          });
                        },
                      ),
                      SizedBox(height: 10,),
                      Text(
                        getTranslations(context).title,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SizedBox(height: 10,),
                      CustomTextFormField(
                          hint: getTranslations(context).event_title,
                          icon: Icons.edit_calendar_rounded,
                          controller: eventTitleController,
                          maxLines: 1,
                          validator: (value){
                            if(value == null || value.trim().isEmpty){
                              return getTranslations(context).please_fill_this_field;
                            }else{
                              return null;
                            }
                          }
                      ),
                      SizedBox(height: 10,),
                      Text(
                        getTranslations(context).description,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SizedBox(height: 10,),
                      CustomTextFormField(
                          hint: getTranslations(context).event_description,
                          isIconVisible: false,
                          controller: eventDescriptionController,
                          maxLines: 4,
                          validator: (value){
                            if(value == null || value.trim().isEmpty){
                              return getTranslations(context).please_fill_this_field;
                            }else{
                              return null;
                            }
                          }
                      ),
                      SizedBox(height: 15,),
                      Row(
                        //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(
                            Icons.calendar_month,
                            size: 22,
                            color: Theme.of(context).textTheme.bodySmall?.color,
                          ),
                          SizedBox(width: 5,),
                          Text(
                            getTranslations(context).event_date,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Expanded(child: SizedBox()),
                          GestureDetector(
                            onTap: (){},
                            child: Text(
                              '30/11/2024',
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15,),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_outlined,
                            size: 22,
                            color: Theme.of(context).textTheme.bodySmall?.color,
                          ),
                          SizedBox(width: 5,),
                          Text(
                            getTranslations(context).event_time,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Expanded(child: SizedBox()),
                          GestureDetector(
                            onTap: (){},
                            child: Text(
                             '11:22PM',
                              style: Theme.of(context).textTheme.displayMedium,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Text(
                        getTranslations(context).location,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SizedBox(height: 10,),
                      CustomRoundedContainerWithStroke(
                          text: 'Cairo, Egypt',
                          iconName: Icons.my_location
                      ),
                      SizedBox(height: 20),
                      CustomRoundedPurpleButton(
                          onClick: (){},
                          title: getTranslations(context).edit_event
                      )
                    ],
                  ),
                ),

              ),
            ),
          ),
        )
    );
  }
}