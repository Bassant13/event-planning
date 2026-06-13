
import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/ui/core/widgets/custom_rounded-purple_button.dart';
import 'package:evently_final/ui/core/widgets/language_animated_toggle_switch.dart';
import 'package:evently_final/ui/core/widgets/theme_animated_toggle_switch.dart';
import 'package:evently_final/ui/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../core/assets/images.dart';


class OnBoarding extends StatefulWidget{
  static const String routeName = 'onBoarding';
  @override
  State<OnBoarding> createState() => _OnBoardingState();
}
 PageController pageController = PageController();
int currentIndex = 0;
List<String> onBoardingImage = [
  AppImages.firstOnBoarding,
  AppImages.secondOnBoarding,
  AppImages.thirdOnBoarding,
  AppImages.fourthOnBoarding,
];
class _OnBoardingState extends State<OnBoarding> {

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();

    List<String> onBoardingTitle = [
      getTranslations(context).first_onboarding_title,
      getTranslations(context).second_onboarding_title,
      getTranslations(context).third_onboarding_title,
      getTranslations(context).fourth_onboarding_title,

    ];
    List<String> onBoardingDescription = [
      getTranslations(context).first_onboarding_desc,
      getTranslations(context).second_onboarding_desc,
      getTranslations(context).third_onboarding_desc,
      getTranslations(context).fourth_onboarding_desc,
    ];
    return SafeArea(
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 20),
            child: PageView(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        AppImages.smallLogo,
                        color: Theme.of(context).primaryColor,
                      ),
                      Image.asset(
                        onBoardingImage[currentIndex],
                        color: Theme.of(context).primaryColor,
                      ),
                      Text(
                        onBoardingTitle[currentIndex],
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        onBoardingDescription[currentIndex],
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      currentIndex == 0 ? _firstOnBoardingWidget() : _otherOnBoardingWidget()
                    ],
                  ),
                )
              ],
            ),
          )
    )
    );
  }
  Widget _firstOnBoardingWidget(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              getTranslations(context).language,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            LanguageAnimatedToggleSwich(),
          ],
        ),
        SizedBox(height: 20,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              getTranslations(context).theme,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            ThemeAnimatedToggleSwitch(),
          ],
        ),
        SizedBox(height: 30,),
        CustomRoundedPurpleButton(
          onClick: (){
       setState(() {
         currentIndex++;
       });
           },
            title: getTranslations(context).lets_start,
        )
      ],
    );
}
  Widget _otherOnBoardingWidget(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Transform.flip(
          flipX: Localizations.localeOf(context).languageCode == 'en'? false : true,
          child: IconButton(
            onPressed: () {
              setState(() {
                currentIndex--;
              });
            },
            icon: Icon(
              Icons.arrow_circle_left_outlined,
              color: Theme.of(context).primaryColor,
              size: 50,
            ),

          ),
        ),
        AnimatedSmoothIndicator(
          activeIndex: currentIndex-1,
          count: 3,
          effect: ExpandingDotsEffect(),

        ),
        Transform.flip(
          flipX: Localizations.localeOf(context).languageCode == 'en'? false : true,
          child: IconButton(
            onPressed: () {
              if(currentIndex == onBoardingImage.length -1){
                Navigator.pushNamed(context, Login.routeName);
              }else{
                setState(() {
                  currentIndex++;
                });
              }
            },
            icon: Icon(
              Icons.arrow_circle_right_outlined,
              color: Theme.of(context).primaryColor,
              size: 50,
            ),

          ),
        )
      ],
    );
  }
}