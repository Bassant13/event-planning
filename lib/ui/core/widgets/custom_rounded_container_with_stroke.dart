import 'package:flutter/material.dart';

import '../mobile_size.dart';

class CustomRoundedContainerWithStroke extends StatelessWidget{
  String text;
  IconData iconName;
  bool isArrowVisible;
  Widget? widget;
  CustomRoundedContainerWithStroke({
    required this.text,
    required this.iconName,
    this.isArrowVisible = true,
    this.widget
});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border.all(
            color: Theme.of(context).primaryColor,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
         child: Padding(
           padding: const EdgeInsets.all(8),
           child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(8)
                ),
                width: getMobileScreenWidth(context) * .13,
                height: getMobileScreenWidth(context) * .12,
                child: Icon(
                  iconName,
                  color: Theme.of(context).scaffoldBackgroundColor,
                  size: 25,
                ),
              ),
              SizedBox(width: 5,),
              Column(
                children: [
                  Text(
                    text,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ],
              ),
              Expanded(child: SizedBox()),
              Visibility(
                visible: isArrowVisible,
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Theme.of(context).textTheme.displayMedium?.color,
                  size: 25,
                ),
              )
            ],
                   ),
         )
    );
  }
}