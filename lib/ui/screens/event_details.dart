import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded_container_with_stroke.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded_image.dart';
import 'package:flutter/material.dart';

import '../../l10n/app_translation.dart';
import '../core/assets/images.dart';
import 'edit_event.dart';

class EventDetails extends StatelessWidget{
  static const String routeName = 'event details';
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
          title: Row(
            children: [
              Text(
                getTranslations(context).event_details,
                style: Theme.of(context).textTheme.displayLarge,
              ),
              Expanded(
                  child: SizedBox()
              ),
              IconButton(
                onPressed: (){
                  Navigator.pushNamed(context, EditEvent.routeName);
                },
                icon: Icon(
                Icons.edit,
                size: 25,
                color: Theme.of(context).primaryColor,
              )),
              SizedBox(width: 5,),
              IconButton(
                onPressed: (){},
                icon: Icon(
                    Icons.delete,
                    size: 25,
                    color: AppColors.red
                ),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomRoundedImage(
                    imageName: AppImages.sportDark
                ),
                SizedBox(height: 20,),
               Text(
                 'We Are Going To Play Football',
                 style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 24),
               ),
                SizedBox(height: 10,),
                CustomRoundedContainerWithStroke(
                    text: '21 November 2024',
                    iconName: Icons.calendar_month
                ),
                SizedBox(height: 10,),
                CustomRoundedContainerWithStroke(
                    text: 'Cairo , Egypt',
                    iconName: Icons.my_location
                ),
                SizedBox(height: 10,),
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Theme.of(context).primaryColor
                    )
                  ),
                  child: Image.asset(AppImages.map),
                ),
                SizedBox(height: 10,),
                Text(
                  getTranslations(context).description,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 5,),
                Text(
                  'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}