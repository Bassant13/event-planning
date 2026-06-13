import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget{
  Color borderSideColor;
  IconData categoryIcon;
  String categoryName;
   CategoryCard({
     super.key,
     required this.borderSideColor,
     required this.categoryIcon,
     required this.categoryName,
    });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150.5,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: borderSideColor
        ),
        shape: BoxShape.rectangle
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10 ,vertical: 0),
        child: Row(
          children: [
            Icon(
              categoryIcon,
            ),
            SizedBox(width: 3,),
            Text(
              categoryName,
             style: TextStyle(
               fontWeight: FontWeight.normal,
               fontSize: 14,
             )
            )
          ],
        ),
      ),
    );
  }
}