import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/providers/language_provider.dart';
import 'package:evently_final/providers/theme_provider.dart';
import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:evently_final/ui/core/widgets/custom_drop_down_menu_with_title.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/mobile_size.dart';

class ProfileTab extends StatefulWidget{
  static const String routeName = 'profile';

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}
class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<LanguageProvider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    String currentLanguage ;
    if(languageProvider.currentLocale == 'ar') {
      currentLanguage = 'العربية';
    }else{
      currentLanguage = 'English';
    }

    String currentTheme ;
    if(themeProvider.currentTheme == ThemeMode.light) {
      currentTheme = getTranslations(context).light;
    }else{
      currentTheme = getTranslations(context).dark;
    }
    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(getMobileScreenWidth(context),getMobileScreenHeight(context)*.25),
          child: Container(
            color: Theme.of(context).primaryColor,
            child:  Padding(
              padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'John Safwat',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  SizedBox(height: 5,),
                  Text(
                    'johnsafwat.route@gmail.com',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 30),
          child: Column(
            children: [
              CustomDropDownMenuWithTitle(
                menuTitle: getTranslations(context).language,
                menuItemList: ['العربية','English'],
                currentValue: currentLanguage,
                onChange: (value){
                  setState(() {
                    currentLanguage = value ?? '';
                  });
                  if(currentLanguage == 'العربية'){
                    languageProvider.changeLocale('ar');
                  }else if(currentLanguage == 'English'){
                    languageProvider.changeLocale('en');
                  }
                },
              ),
              SizedBox(height: 15,),
              CustomDropDownMenuWithTitle(
                menuTitle: getTranslations(context).theme,
                menuItemList: [getTranslations(context).light,getTranslations(context).dark],
                currentValue: currentTheme,
                onChange: (value){
                  setState(() {
                    currentTheme = value ?? '';
                  });
                  if(currentTheme == getTranslations(context).light){
                    themeProvider.changeTheme(ThemeMode.light);
                  }else if(currentTheme == getTranslations(context).dark){
                    themeProvider.changeTheme(ThemeMode.dark);
                  }
                },
              ),

              SizedBox(height: 200,),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)
                      )
                  ),
                  onPressed: (){},
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        Icon(
                          Icons.logout,
                          size: 20,
                          color: Theme.of(context).textTheme.labelMedium?.color,
                        ),
                        SizedBox(width: 5,),
                        Text(
                          getTranslations(context).logout,
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.normal),
                        )
                      ],
                    ),
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
  }
