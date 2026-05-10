import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:list_todo/controllers/category_controller.dart';
import 'package:list_todo/controllers/date_controller.dart';
import 'package:list_todo/controllers/repository_controller.dart';
import 'package:list_todo/controllers/task_controller.dart';
import 'package:list_todo/controllers/theme_controller.dart';
import 'package:list_todo/controllers/time_controller.dart';
import 'package:list_todo/controllers/reminder_controller.dart';
import 'package:list_todo/language/lang.dart';
import 'package:list_todo/language/lang_controller.dart';
import 'package:list_todo/screen/about_app.dart';
import 'package:list_todo/screen/add_task_screen.dart';
import 'package:list_todo/screen/category_demo_screen.dart'; 
import 'package:list_todo/screen/home.dart';
import 'package:list_todo/screen/privacy_policy.dart';
import 'package:list_todo/screen/trash_screen.dart';   
import 'package:shared_preferences/shared_preferences.dart';

// Global variable for shared preferences
SharedPreferences? sharedPreferences;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize date formatting for all locales
    await initializeDateFormatting();

    // Initialize shared preferences
    sharedPreferences = await SharedPreferences.getInstance();

    // Initialize controllers before running the app
    initializeControllers();

    runApp(const MyApp());
  } catch (e) {
    runApp(ErrorApp(error: e.toString()));
  }
}

// Error app widget for handling initialization failures
class ErrorApp extends StatelessWidget {
  final String error;

  const ErrorApp({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'App Initialization Error'.tr,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  error,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Get.find<MyLangController>().intialLang,
      fallbackLocale: const Locale('en'),
      translations: MyLang(),
      theme: Get.find<ThemeController>().currentTheme,
      home: const Home(),
      getPages: [
        GetPage(name: "/home", page: () => const Home()),
        GetPage(name: "/add", page: () => const AddTaskScreen()),
        GetPage(name: "/about", page: () => const AboutApp()),
        GetPage(name: "/privacy", page: () => const PrivacyPolicy()),
        GetPage(name: "/category-demo", page: () => const CategoryDemoScreen()),
        GetPage(name: "/trash", page: () => const TrashScreen()),
      ],
      // Add performance optimizations
      builder: (context, child) {
        // Wrap with performance monitoring
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            // Optimize text scaling for better performance
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaleFactor.clamp(0.8, 1.2),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}

// Initialize controllers with proper error handling and dependency order
void initializeControllers() {
  try {
    // Initialize controllers in dependency order
    Get.put(MyLangController());
    Get.put(ThemeController()); // إضافة ThemeController
    Get.put(RepositoryController());
    Get.put(TaskController(Get.find<RepositoryController>().taskRepository));
    Get.put(CategoryController());
    Get.put(DateController());
    Get.put(TimeController());
    Get.put(ReminderController());
  } catch (e, stackTrace) {
    debugPrint('Error initializing controllers: $e');
    debugPrint('Stack trace: $stackTrace');
    // Re-throw to prevent app from running with incomplete initialization
    rethrow;
  }
}
