import 'package:evently_final/ui/core/widgets/category_card.dart';
import 'package:flutter/material.dart';

import '../../../l10n/app_translation.dart';

class CategoryTabBar extends StatelessWidget{
  Color? indicatorColor;
  Color? selectedTabColor;
  bool isAllTabVisible ;
  Function(int)? onClick;
  CategoryTabBar({
    required this.indicatorColor,
    required this.selectedTabColor,
    this.isAllTabVisible = false,
    this.onClick

});
  @override
  Widget build(BuildContext context) {
    List<Widget> tabsList = [
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.all_out_sharp,
        categoryName: getTranslations(context).all,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.directions_bike_outlined,
        categoryName: getTranslations(context).sport,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.cake,
        categoryName: getTranslations(context).birthday,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.laptop,
        categoryName: getTranslations(context).meeting,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.sports_handball_outlined,
        categoryName: getTranslations(context).gaming,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.fastfood,
        categoryName: getTranslations(context).eating,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.holiday_village,
        categoryName: getTranslations(context).holiday,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.grass,
        categoryName: getTranslations(context).exhibition,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.work_outlined,
        categoryName: getTranslations(context).work_shop,
      ),
      CategoryCard(
        borderSideColor: indicatorColor!,
        categoryIcon: Icons.menu_book_sharp,
        categoryName: getTranslations(context).book_club,
      ),

    ];

    return TabBar(
      onTap: onClick,
      dividerColor: Colors.transparent,
      isScrollable: true,
      labelColor: selectedTabColor,
      unselectedLabelColor: indicatorColor,
      indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
        color: indicatorColor
      ),
      tabs:  isAllTabVisible == true? tabsList : tabsList.sublist(1),
    );
  }
}