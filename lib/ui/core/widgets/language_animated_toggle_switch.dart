import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evently_final/providers/language_provider.dart';
import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

class LanguageAnimatedToggleSwich extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<LanguageProvider>(context);
    return SizedBox(
      child: AnimatedToggleSwitch<String>.rolling(
          current: languageProvider.currentLocale,
          values: ['en', 'ar'],
          style: ToggleStyle(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              borderColor: Theme.of(context).primaryColor,
              indicatorColor: Theme.of(context).primaryColor

          ),
          onChanged: (newLocale) {
            languageProvider.changeLocale(newLocale);

          },
          iconBuilder: (value, foreground){
            if (value == 'en') {
              return Flag(Flags.united_states_of_america);
            } else{
              return Flag(Flags.egypt);
            }
          }
      ),
    );
  }
}
String currentLocale = 'en';