import 'dart:ui' show Locale;
import 'package:get/get.dart';
import 'package:list_todo/main.dart';
import 'package:list_todo/widget/helper.dart';

class MyLangController extends GetxController {
  Locale? intialLang;

  static const _supportedCodes = {'ar', 'en'};

  @override
  void onInit() {
    super.onInit();
    // Initialize language after sharedPreferences is available
    if (sharedPreferences?.getString("lang") == null) {
      final device = Get.deviceLocale?.languageCode;
      intialLang = (device != null && _supportedCodes.contains(device))
          ? Locale(device)
          : const Locale('en');
    } else {
      final code = sharedPreferences!.getString("lang")!;
      final normalized = _supportedCodes.contains(code) ? code : 'en';
      if (normalized != code) {
        sharedPreferences?.setString("lang", normalized);
      }
      intialLang = Locale(normalized);
    }
  }

  void changeLang(String codLang) {
    final code = _supportedCodes.contains(codLang) ? codLang : 'en';
    final locale = Locale(code);
    sharedPreferences?.setString("lang", code);
    Get.updateLocale(locale);
    // Clear date cache when language changes to update date formats
    Helpers.clearDateCache();
  }
}
