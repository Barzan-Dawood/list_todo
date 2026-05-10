import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:list_todo/main.dart';
import 'package:list_todo/widget/helper.dart';

class MyLangController extends GetxController {
  Locale? intialLang;

  @override
  void onInit() {
    super.onInit();
    // Initialize language after sharedPreferences is available
    intialLang = sharedPreferences?.getString("lang") == null
        ? Get.deviceLocale
        : Locale(sharedPreferences!.getString("lang")!);
  }

  void changeLang(String codLang) {
    Locale locale = Locale(codLang);
    sharedPreferences?.setString("lang", codLang);
    Get.updateLocale(locale);
    // Clear date cache when language changes to update date formats
    Helpers.clearDateCache();
  }
}
