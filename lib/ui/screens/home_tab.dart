import 'package:evently_final/l10n/app_translation.dart';
import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:evently_final/ui/core/mobile_size.dart';
import 'package:evently_final/ui/core/widgets/category_card.dart';
import 'package:evently_final/ui/core/widgets/category_tab_bar.dart';
import 'package:evently_final/ui/core/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTab  extends StatefulWidget{
  static const String routeName = 'home';

  @override
  State<HomeTab> createState() => _HomeTabState();
}
int currentIndex = 0;
class _HomeTabState extends State<HomeTab>  {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: DefaultTabController(
          length: 9 ,
          initialIndex: 0,
          child: Scaffold(
            appBar: PreferredSize(
              preferredSize: Size(getMobileScreenWidth(context),getMobileScreenHeight(context)*.25),
              child: Container(
                color: Theme.of(context).primaryColor,
                child:  Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 16).r,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            getTranslations(context).welcome_back,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          Row(
                            children: [
                              Icon(
                                  Theme.of(context).brightness == Brightness.light ? Icons.sunny
                                      : Icons.dark_mode,
                                  color: Theme.of(context).textTheme.titleSmall?.color
                              ),
                              SizedBox(width: 5,),
                              Container(
                                  height: 35,
                                  width: 35,
                                  decoration: BoxDecoration(
                                      color: Theme.of(context).textTheme.titleSmall?.color,
                                      borderRadius: BorderRadius.circular(8.r)
                                  ),
                                  child: Center(
                                    child: Text(
                                      Localizations.localeOf(context).languageCode == 'en'? 'En' : 'Ar',
                                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold,color: Theme.of(context).primaryColor),
                                    ),
                                  )
                              ),
                            ],
                          ),
                        ],
                      ),
                          Text(
                            'John Safwat',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: Theme.of(context).textTheme.titleSmall?.color,
                          ),
                          Text(
                            'Cairo , Egypt',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                     10.horizontalSpace,
                     CategoryTabBar(
                       onClick: (index){
                       },
                         indicatorColor: Theme.of(context).textTheme.titleSmall?.color,
                        // isAllTabVisible: true,
                         selectedTabColor: Theme.of(context).primaryColor,

                     )
                    ],
                  ),
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 100).r,
              child:  Column(
                children: [
                  EventCard(),
                ],
              ),
          
              ),
            ),
        ),
    );
  }
}