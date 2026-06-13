import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:evently_final/ui/core/widgets/category_tab_bar.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded-purple_button.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded_container_with_stroke.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded_image.dart';
import 'package:evently_final/ui/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/assets/images.dart';
import '../core/mobile_size.dart';

class CreateEventScreen extends StatefulWidget{
static String routeName = 'create event';
  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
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

class _CreateEventScreenState extends State<CreateEventScreen> {
  @override
  Widget build(BuildContext context) {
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
                 getTranslations(context).create_event,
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
                              getTranslations(context).choose_date,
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
                              getTranslations(context).choose_time,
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
                          text: getTranslations(context).choose_event_location,
                          iconName: Icons.my_location
                      ),
                      SizedBox(height: 20),
                      CustomRoundedPurpleButton(
                        onClick: (){},
                          title: getTranslations(context).add_event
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