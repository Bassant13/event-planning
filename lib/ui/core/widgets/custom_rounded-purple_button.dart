import 'package:flutter/material.dart';


class CustomRoundedPurpleButton extends StatelessWidget{
  String title;
  Function()? onClick;
  CustomRoundedPurpleButton({
    required this.title,
    this.onClick
});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onClick,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          title,
          style: Theme.of(context).textTheme.labelMedium,
        ),
      ),
      style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)
          )
      ),
    );
  }
}