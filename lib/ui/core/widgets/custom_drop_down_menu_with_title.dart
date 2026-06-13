import 'package:evently_final/ui/core/mobile_size.dart';
import 'package:evently_final/ui/screens/onboarding.dart';
import 'package:evently_final/ui/screens/profile_tab.dart';
import 'package:flutter/material.dart';

class CustomDropDownMenuWithTitle extends StatelessWidget{
    String menuTitle ;
    List<String> menuItemList;
    String currentValue;
    Function(String?)? onChange;
    CustomDropDownMenuWithTitle({
      required this.menuTitle,
      required this.menuItemList,
      required this.currentValue,
      this.onChange
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          menuTitle,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10,),
             Container(
               decoration: BoxDecoration(
                   border: Border.all(
                     color: Theme.of(context).primaryColor,
                     width: 1.5
                   ),
                   borderRadius: BorderRadius.circular(16),
               ),
               child: DropdownButton<String>(
                 borderRadius: BorderRadius.circular(16),
                 menuWidth: getMobileScreenWidth(context) /2,
                 isExpanded: true,
                dropdownColor: Theme.of(context).scaffoldBackgroundColor,
                underline: ColoredBox(color: Colors.transparent),
                padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                style: Theme.of(context).textTheme.bodyLarge,
              icon: Icon(
                Icons.arrow_drop_down_rounded,
                size: 45,
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
              value: currentValue,
              items: menuItemList.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                      value,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                );
              }).toList(),
              onChanged: onChange
              //     (value){
              //      setState(() {
              //        widget.currentValue = value ?? '';
              //      });
              // }
               ),
             ),
      ],
    );
  }
}