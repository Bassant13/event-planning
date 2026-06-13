import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently_final/providers/theme_provider.dart';
import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeAnimatedToggleSwitch extends StatefulWidget{
  @override
  State<ThemeAnimatedToggleSwitch> createState() => _ThemeAnimatedToggleSwitchState();
}
  ThemeMode currentTheme = ThemeMode.light;
class _ThemeAnimatedToggleSwitchState extends State<ThemeAnimatedToggleSwitch> {
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    return SizedBox(
      child: AnimatedToggleSwitch<ThemeMode>.rolling(
        current: themeProvider.currentTheme,
        values: [ThemeMode.light,ThemeMode.dark],
        style: ToggleStyle(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          borderColor: Theme.of(context).primaryColor,
          indicatorColor: Theme.of(context).primaryColor
        ),
        onChanged: (newTheme){
          themeProvider.changeTheme(newTheme);
        },
        iconBuilder: (value,foreground){
          if(value == ThemeMode.light){
            return Icon(
                Icons.sunny,
              color: AppColors.light
            );
          }else{
            return Icon(
                Icons.dark_mode,
              color: AppColors.dark,
            );
          }
        },
      )
    );
  }
}