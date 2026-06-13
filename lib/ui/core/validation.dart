

import 'package:evently_final/l10n/app_translation.dart';
import 'package:flutter/cupertino.dart';

class Validation{
static String? validateName(String? userName,BuildContext context){
  if(userName == null || userName.trim().isEmpty){
    return getTranslations(context).enter_name;
  }else{
    return null;
  }
}
static String? validateEmail(String? email,BuildContext context){
  if(email == null || email.trim().isEmpty){
    return getTranslations(context).enter_email;
  }else if(!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)){
    return getTranslations(context).invalid_email;
  }else{
    return null;
  }
}
static String? validatePassword(String? password,BuildContext context){
  if(password == null || password.trim().isEmpty){
    return getTranslations(context).enter_password;
  }else if(password.length < 6){
    return getTranslations(context).invalid_password;
  }else{
    return null;
  }
}
static String? validateConfirmPassword(String? confirmPassword,String? password,BuildContext context){
  if(confirmPassword == null || confirmPassword.trim().isEmpty){
    return getTranslations(context).re_type_password;
  }else if(confirmPassword != password){
    return getTranslations(context).password_does_not_match;
  }else{
    return null;
  }
}
}