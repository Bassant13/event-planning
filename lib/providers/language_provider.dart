

import 'package:flutter/cupertino.dart';

class LanguageProvider extends ChangeNotifier{
  String currentLocale = 'en';
  void changeLocale(String newLocale){
    if(currentLocale == newLocale){
      return;
    }else{
      currentLocale = newLocale;
    }
    notifyListeners();
  }
}