import 'package:evently_final/ui/core/assets/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget{
  String hint;
  IconData? icon;
  bool isPassword;
  bool isIconVisible;
  TextEditingController controller;
  String? Function(String?)? validator;
  int? maxLines;
  CustomTextFormField({
    required this.hint,
     this.icon,
    this.isPassword = false,
    this.isIconVisible = true,
    required this.controller,
    required this.validator,
    this.maxLines
});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      style: Theme.of(context).textTheme.labelSmall,
      cursorColor: Theme.of(context).textTheme.labelSmall?.color,
      autofocus: false,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: Theme.of(context).textTheme.labelSmall,
        prefixIcon: isIconVisible ? Icon(
          icon,
          color: Theme.of(context).textTheme.labelSmall?.color,
          size: 20,
        ) : SizedBox(width: 0,),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Theme.of(context).brightness == Brightness.light ? AppColors.darkGray : Theme.of(context).primaryColor,
          ),
        )
      ),
    );
  }
}