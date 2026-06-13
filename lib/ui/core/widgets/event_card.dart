import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:evently_final/ui/core/mobile_size.dart';
import 'package:flutter/material.dart';

import '../assets/images.dart';

class EventCard extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return  Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              height: getMobileScreenHeight(context) * .28,
                width: getMobileScreenWidth(context) ,
                AppImages.birthdayDark,
                fit: BoxFit.fill,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10,left: 10),
            child: Container(
              height: getMobileScreenWidth(context) *.15,
              width: getMobileScreenWidth(context) *.15,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Theme.of(context).scaffoldBackgroundColor
              ),
              child: Center(child: Text('22')),
            ),
          ),

          Padding(
            padding:  EdgeInsets.only(top: getMobileScreenHeight(context) *.28 - getMobileScreenHeight(context) *.28/3,right: 10,left: 10,bottom: 10),
            child: Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).scaffoldBackgroundColor
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text('Meeting for Updating The Development Method')),
                  IconButton(
                      onPressed: (){},
                      icon: Icon(
                        Icons.heart_broken,
                        color: AppColors.lightPurple,
                      )
                  )
                ],
              )
            ),
          )
        ],
     
    );
  }
}