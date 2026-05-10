import 'package:get/get.dart';

class MyLang implements Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    // arbic
    "ar": {
      "List ToDo": "قائمة المهام",
      "Add": "اضافة",
      "Completed": "مكتمل",
      "Add New Task": "اضافة المهمة جديدة",
      "Task Title": "عنوان المهمة",
      "Title": "عنوان",
      "Title Note": "تفاصيل المهمة",
      "Save": "حفظ",
      "Task Add Successfully": "تمت إضافة المهمة بنجاح",
      "Task Title cannot be empty": "لا يمكن أن يكون عنوان المهمة فارغًا",
      "Note": "تفاصيل",
      "Task incompleted": "المهمة غير مكتملة",
      "Task completed": "تمت المهمة",
      "Category": "فئة",
      "No": "لا",
      "Task Delete Successfully": "تم حذف المهمة بنجاح",
      "Not Completed": "غير مكتمل",
      "No pending tasks": "لا توجد مهام معلّقة",
      "No completed tasks yet": "لا توجد مهام مكتملة بعد",
      "Start by adding a new task": "ابدأ بإضافة مهمة جديدة",
      "Completed tasks appear here when you finish them":
          "ستُعرض هنا المهام التي تُكملها",
      "Yes": "نعم",
      "Are you sure you want to delete this task ?":
          "هل أنت متأكد أنك تريد حذف هذه المهمة؟",
      "Date": "التاريخ",
      "Time": "الساعة",
      "Language": "اللغة",
      "Theme": "السمة",
      "about": "عن",
      "task to be completed on ": "المهمة التي يجب إكمالها ",
      "There is no note in this task": "لا يوجد ملاحظة في هذه المهمة",
      "task completed": "تمت المهمة",
      "Choose Language": "اختر اللغة",
      "Arbic": "العربية",
      "English": "الانكليزية",
      "About App": "حول التطبيق",
      "txt1":
          " قائمة المهام عبارة عن تطبيق للمذكرات يمكنك من خلاله تدوين جميع تجاربك وأفكارك خلال اليوم ،يمكنك أيضًا استخدام فئة الأقسام لإدخال المذكرات والملاحظات المختلفة بكل سهولة كل ما عليك فعله هو إدخال عنوان ونص المذكرة.",
      "txt2":
          "ميزة المهام اليومية الأولى هي أنها تمكنك من ترتيب الإدخالات المختلفة وفقًا لذلك إلى فئتهم ومنحهم بطاقات مميزة.يمكنك بعد ذلك البحث عن أي إدخال باستخدام التاريخ. وبفضل هذه الميزة، لن تحتاج إلى تذكر المكان الدقيق الذي كتبت فيه شيئًا ما. ما عليك سوى البحث في التاريخ وسيتم عرض ملاحظاتك الماضية والمستقبلية.",
      "txt3":
          "لذا فهو تطبيق مذكرة شامل، يمنحك واجهة سهلة الاستخدام وأنيقة. لا يحتوي التطبيق على خوادم خارجية. يحتوي على قاعدة البيانات المحلية. يتم تخزين ملاحظاتك فقط في هاتفك",

      "الوضع المظلم": "الوضع المظلم",
      "الوضع الفاتح": "الوضع الفاتح",
      "Privacy Policy": "سياسة الخصوصية",
      "Last Updated: August 2025": "آخر تحديث: أغسطس 2025",
      "Data Collection": "جمع البيانات",
      "Data Storage": "تخزين البيانات",
      "Data Usage": "استخدام البيانات",
      "Third-Party Services": "خدمات الطرف الثالث",
      "Your Rights": "حقوقك",
      "Contact Information": "معلومات الاتصال",
      "privacy_intro":
          "نحن نقدر خصوصيتك ونلتزم بحماية معلوماتك الشخصية. تشرح سياسة الخصوصية هذه كيفية جمع واستخدام وحماية معلوماتك عند استخدام تطبيق قائمة المهام.",
      "privacy_data_collection":
          "لا يجمع تطبيق قائمة المهام أي معلومات شخصية منك. جميع البيانات التي تدخلها (المهام والملاحظات) يتم تخزينها محليًا على جهازك فقط.",
      "privacy_data_storage":
          "جميع بياناتك محفوظة محليًا على جهازك باستخدام قاعدة بيانات SQLite. لا يتم إرسال أي من بياناتك إلى خوادم خارجية أو مشاركتها مع أي طرف ثالث.",
      "privacy_data_usage":
          "يتم استخدام بياناتك فقط لتشغيل التطبيق وعرض المهام والملاحظات التي قمت بإنشائها. لا نستخدم بياناتك لأي غرض آخر.",
      "privacy_third_party":
          "لا نشارك بياناتك مع أي خدمات أو أطراف ثالثة. التطبيق يعمل بشكل مستقل ولا يتطلب أي خدمات خارجية.",
      "privacy_your_rights":
          "لديك الحق الكامل في الوصول إلى بياناتك وتعديلها وحذفها في أي وقت. يمكنك حذف جميع بياناتك من خلال إعدادات التطبيق أو إزالة التطبيق من جهازك.",
      "privacy_contact":
          "إذا كان لديك أي أسئلة حول سياسة الخصوصية هذه، يمكنك التواصل معنا عبر البريد الإلكتروني: support@listtodo.app",

      // Delete dialogs and sheets
      "Delete Task": "حذف المهمة",
      "Cancel": "إلغاء",
      "Delete": "حذف",
      "Delete Task Confirmation": "تأكيد حذف المهمة",
      "Delete Task Warning": "تحذير حذف المهمة",
      "This action cannot be undone": "لا يمكن التراجع عن هذا الإجراء",
      "Task deleted successfully": "تم حذف المهمة بنجاح",
      "Failed to delete task": "فشل في حذف المهمة",
      "Error deleting task": "حدث خطأ أثناء حذف المهمة",
      "Are you sure you want to delete": "هل تريد حذف",
      "This task will be permanently deleted": "سيتم حذف هذه المهمة نهائياً",

      // Category demo screen
      "Category Demo": "عرض الفئات",
      "Horizontal": "أفقية",
      "Grid": "شبكة",
      "Dropdown": "قائمة",
      "Buttons": "أزرار",
      "Stats": "إحصائيات",
      "Choose Task Category": "اختر فئة المهمة",
      "Task Category": "فئة المهمة",
      "tasks": "مهام",

      // Edit task screen
      "Edit Task": "تعديل المهمة",
      "Edit task details": "قم بتعديل تفاصيل المهمة حسب احتياجاتك",
      "Enter task title": "أدخل عنوان المهمة",
      "Task notes": "تفاصيل المهمة",

      "Enter task notes (optional)": "أدخل تفاصيل المهمة (اختياري)",
      "Save Changes": "حفظ التعديلات",
      "Edit task details": "قم بتعديل تفاصيل المهمة حسب احتياجاتك",

      // Sample tasks
      "Sample Task": "مهمة تجريبية",
      "Sample notes": "تفاصيل تجريبية",

      // Error messages
      "App Initialization Error": "خطأ في تهيئة التطبيق",
      "Task updated successfully": "تم تحديث المهمة بنجاح",
      "Error updating task": "حدث خطأ أثناء تحديث المهمة",
      "Task completion cancelled": "تم إلغاء إكمال المهمة",
      "Task completed successfully": "تم إكمال المهمة بنجاح",
      "Task details updated successfully": "تم تحديث تفاصيل المهمة بنجاح",
      "Task copied successfully": "تم نسخ تفاصيل المهمة بنجاح",

      // Task details page labels
      "Category": "الفئة",
      "Title": "العنوان",
      "Status": "الحالة",
      "Task": "مهمة",
      "Notes": "التفاصيل",
      "Task Details": "تفاصيل المهمة",
      "Edit Task": "تعديل المهمة",
      "Copy Task": "نسخ المهمة",
      "Delete Task": "حذف المهمة",
      "Copy": "نسخ",
      "Complete Task": "إكمال المهمة",
      "Cancel Completion": "إلغاء",
      "Completed": "مكتملة",
      "In Progress": "قيد التنفيذ",
      "task_detail_info_heading": "معلومات المهمة:",
      "task_detail_time_prefix": "الوقت:",
      "task_detail_date_prefix": "التاريخ:",
      "task_detail_status_prefix": "الحالة:",
      "task_detail_title_prefix": "العنوان:",
      "task_detail_category_prefix": "الفئة:",
      "task_detail_undo_complete": "إلغاء الإكمال",

      // Trash / deleted tasks
      "trash_bin_title": "سلة المحذوفات",
      "trash_empty_title": "السلة فارغة",
      "trash_empty_subtitle": "لا توجد مهام محذوفة حالياً",
      "trash_empty_hint": "المهام المحذوفة ستظهر هنا",
      "trash_load_error_title": "خطأ في تحميل الصفحة",
      "trash_load_error_subtitle": "يرجى المحاولة مرة أخرى",
      "trash_retry_button": "إعادة المحاولة",
      "trash_tooltip_restore": "استعادة",
      "trash_tooltip_delete_forever": "حذف نهائي",
      "trash_restored_success": "تم استعادة المهمة بنجاح",
      "trash_restore_error": "خطأ في استعادة المهمة",
      "trash_delete_dialog_title": "تأكيد الحذف",
      "trash_delete_dialog_body":
          "هل أنت متأكد من حذف هذه المهمة نهائياً؟ لا يمكن التراجع عن هذا الإجراء.",
      "trash_deleted_success": "تم حذف المهمة نهائياً",
      "trash_delete_error": "خطأ في حذف المهمة",
      "trash_empty_all_title": "إفراغ السلة",
      "trash_empty_all_body":
          "هل أنت متأكد من إفراغ السلة؟ سيتم حذف جميع المهام المحذوفة نهائياً.",
      "trash_emptied_success": "تم إفراغ السلة بنجاح",
      "trash_empty_error": "خطأ في إفراغ السلة",

      // Theme, language picker, notifications, delete flows
      "theme_light_mode": "الوضع الفاتح",
      "theme_dark_mode": "الوضع المظلم",
      "language_option_arabic": "العربية",
      "language_option_english": "الإنجليزية",
      "selected_category_label": "الفئة المختارة",
      "delete_task_confirm_named": "هل أنت متأكد أنك تريد حذف @title؟",
      "notif_channel_tasks": "تذكيرات المهام",
      "notif_channel_tasks_desc": "إشعارات تذكير المهام",
      "notif_reminder_title": "تذكير: @title",
      "notif_body_time_date": "الموعد: @time\nالتاريخ: @date",
      "deleting_task_progress": "جاري حذف المهمة...",
      "please_wait": "يرجى الانتظار",
      "delete_task_permanent_warning":
          "لا يمكن التراجع عن هذا الإجراء. ستُحذف المهمة نهائياً.",

      // Reminders section
      "Reminders": "التذكيرات",
      "Enable Reminders": "تفعيل التذكيرات",
      "Reminders Activated": "مفعل",
      "Reminders Deactivated": "غير مفعل",
      "Selected Reminder": "التذكير المختار",
      "Reminder Type": "نوع التذكير",
      "Choose Reminder": "اختر التذكير",
      "Reminder Settings": "إعدادات التذكير",
      "No Reminder": "بدون تذكير",
      "On Time": "في الوقت المحدد",
      "5 Minutes Before": "قبل 5 دقائق",
      "15 Minutes Before": "قبل 15 دقيقة",
      "30 Minutes Before": "قبل 30 دقيقة",
      "1 Hour Before": "قبل ساعة واحدة",
      "2 Hours Before": "قبل ساعتين",
      "1 Day Before": "قبل يوم واحد",
      "Custom": "مخصص",
    },

    //english
    "en": {
      "List ToDo": "List ToDo",
      "Add": "Add",
      "Completed": "Completed",
      "Add New Task": "Add New Task",
      "Task Title": "Task Title",
      "Title": "Title",
      "Title Note": "Task Description",
      "Save": "Save",
      "Task Add Successfully": "Task Add Successfully",
      "Task Title cannot be empty": "Task Title cannot be empty",
      "Note": "Details",
      "Task incompleted": "Task incompleted",
      "Task completed": "Task completed",
      "Category": "Category",
      "No": "No",
      "Task Delete Successfully": "Task Delete Successfully",
      "Not Completed": "Not Completed",
      "No pending tasks": "No pending tasks",
      "No completed tasks yet": "No completed tasks yet",
      "Start by adding a new task": "Start by adding a new task",
      "Completed tasks appear here when you finish them":
          "Tasks you mark complete will appear here",
      "Yes": "delete",
      "Are you sure you want to delete this task ?":
          "Are you sure you want to delete this task ?",
      "Date": "Date",
      "Time": "Time",
      "Language": "Language",
      "Theme": "Theme",
      "about": "about",
      "task to be completed on ": "task to be completed on ",
      "There is no note in this task": "There is no note in this task",
      "task completed": "task completed",
      "Choose Language": "Choose Language",
      "Arbic": "Arbic",
      "English": "English",
      "About App": "About App",
      "txt1":
          "To-Do List is a diary application through which you can write down all your experiences and thoughts during the day. You can also use the Sections category to enter different memos and notes with ease. All you have to do is enter the title and text of the memo.",
      "txt2":
          "The first daily quest feature is that it enables you to arrange the different entries accordingly into their category and give them distinct cards. You can then search for any entry using the date. Thanks to this feature, you won't need to remember the exact place where you wrote something. Simply search the history and your past and future notes will be displayed.",
      "txt3":
          "So it is an all-in-one memo app, which gives you an easy-to-use and elegant interface. The application does not contain external servers. Contains the local database. Your notes are only stored in your phone",

      "الوضع المظلم": "Dark Mode",
      "الوضع الفاتح": "Light Mode",
      "Privacy Policy": "Privacy Policy",
      "Last Updated: December 2024": "Last Updated: December 2024",
      "Data Collection": "Data Collection",
      "Data Storage": "Data Storage",
      "Data Usage": "Data Usage",
      "Third-Party Services": "Third-Party Services",
      "Your Rights": "Your Rights",
      "Contact Information": "Contact Information",
      "privacy_intro":
          "We value your privacy and are committed to protecting your personal information. This Privacy Policy explains how we collect, use, and protect your information when you use the List ToDo application.",
      "privacy_data_collection":
          "The List ToDo application does not collect any personal information from you. All data you enter (tasks and notes) is stored locally on your device only.",
      "privacy_data_storage":
          "All your data is stored locally on your device using SQLite database. None of your data is sent to external servers or shared with any third parties.",
      "privacy_data_usage":
          "Your data is used only to operate the application and display the tasks and notes you have created. We do not use your data for any other purpose.",
      "privacy_third_party":
          "We do not share your data with any third-party services. The application operates independently and does not require any external services.",
      "privacy_your_rights":
          "You have full rights to access, modify, and delete your data at any time. You can delete all your data through the app settings or by removing the app from your device.",
      "privacy_contact":
          "If you have any questions about this Privacy Policy, you can contact us via email: support@listtodo.app",

      // Delete dialogs and sheets
      "Delete Task": "Delete Task",
      "Cancel": "Cancel",
      "Delete": "Delete",
      "Delete Task Confirmation": "Delete Task Confirmation",
      "Delete Task Warning": "Delete Task Warning",
      "This action cannot be undone": "This action cannot be undone",
      "Task deleted successfully": "Task deleted successfully",
      "Failed to delete task": "Failed to delete task",
      "Error deleting task": "Error deleting task",
      "Are you sure you want to delete": "Are you sure you want to delete",
      "This task will be permanently deleted":
          "This task will be permanently deleted",

      // Category demo screen
      "Category Demo": "Category Demo",
      "Horizontal": "Horizontal",
      "Grid": "Grid",
      "Dropdown": "Dropdown",
      "Buttons": "Buttons",
      "Stats": "Stats",
      "Choose Task Category": "Choose Task Category",
      "Task Category": "Task Category",
      "tasks": "tasks",

      // Edit task screen
      "Edit Task": "Edit Task",
      "Edit task details": "Edit task details according to your needs",
      "Enter task title": "Enter task title",
      "Task notes": "Task Details",
      "Enter task notes (optional)": "Enter task details (optional)",
      "Save Changes": "Save Changes",
      "Edit task details": "Edit task details according to your needs",

      // Sample tasks
      "Sample Task": "Sample Task",
      "Sample notes": "Sample details",

      // Error messages
      "App Initialization Error": "App Initialization Error",
      "Task updated successfully": "Task updated successfully",
      "Error updating task": "Error updating task",
      "Task completion cancelled": "Task completion cancelled",
      "Task completed successfully": "Task completed successfully",
      "Task details updated successfully": "Task details updated successfully",
      "Task copied successfully": "Task copied successfully",

      // Task details page labels
      "Category": "Category",
      "Title": "Title",
      "Status": "Status",
      "Task": "Task",
      "Notes": "Details",
      "Task Details": "Task Details",
      "Edit Task": "Edit Task",
      "Copy Task": "Copy Task",
      "Delete Task": "Delete Task",
      "Copy": "Copy",
      "Complete Task": "Complete Task",
      "Cancel Completion": "Cancel",
      "Completed": "Completed",
      "In Progress": "In Progress",
      "task_detail_info_heading": "Task information:",
      "task_detail_time_prefix": "Time:",
      "task_detail_date_prefix": "Date:",
      "task_detail_status_prefix": "Status:",
      "task_detail_title_prefix": "Title:",
      "task_detail_category_prefix": "Category:",
      "task_detail_undo_complete": "Undo completion",

      // Trash / deleted tasks
      "trash_bin_title": "Trash",
      "trash_empty_title": "Trash is empty",
      "trash_empty_subtitle": "No deleted tasks yet",
      "trash_empty_hint": "Deleted tasks will appear here",
      "trash_load_error_title": "Error loading page",
      "trash_load_error_subtitle": "Please try again",
      "trash_retry_button": "Retry",
      "trash_tooltip_restore": "Restore",
      "trash_tooltip_delete_forever": "Delete permanently",
      "trash_restored_success": "Task restored successfully",
      "trash_restore_error": "Error restoring task",
      "trash_delete_dialog_title": "Confirm deletion",
      "trash_delete_dialog_body":
          "Permanently delete this task? This action cannot be undone.",
      "trash_deleted_success": "Task permanently deleted",
      "trash_delete_error": "Error deleting task",
      "trash_empty_all_title": "Empty trash",
      "trash_empty_all_body":
          "Permanently delete all tasks in the trash? This cannot be undone.",
      "trash_emptied_success": "Trash emptied successfully",
      "trash_empty_error": "Error emptying trash",

      // Theme, language picker, notifications, delete flows
      "theme_light_mode": "Light mode",
      "theme_dark_mode": "Dark mode",
      "language_option_arabic": "Arabic",
      "language_option_english": "English",
      "selected_category_label": "Selected category",
      "delete_task_confirm_named": "Are you sure you want to delete @title?",
      "notif_channel_tasks": "Task reminders",
      "notif_channel_tasks_desc": "Notifications for task reminders",
      "notif_reminder_title": "Reminder: @title",
      "notif_body_time_date": "Time: @time\nDate: @date",
      "deleting_task_progress": "Deleting task...",
      "please_wait": "Please wait",
      "delete_task_permanent_warning":
          "This cannot be undone. The task will be permanently deleted.",

      "Last Updated: August 2025": "Last Updated: August 2025",

      // Reminders section
      "Reminders": "Reminders",
      "Enable Reminders": "Enable Reminders",
      "Reminders Activated": "Activated",
      "Reminders Deactivated": "Deactivated",
      "Selected Reminder": "Selected Reminder",
      "Reminder Type": "Reminder Type",
      "Choose Reminder": "Choose Reminder",
      "Reminder Settings": "Reminder Settings",
      "No Reminder": "No Reminder",
      "On Time": "On Time",
      "5 Minutes Before": "5 Minutes Before",
      "15 Minutes Before": "15 Minutes Before",
      "30 Minutes Before": "30 Minutes Before",
      "1 Hour Before": "1 Hour Before",
      "2 Hours Before": "2 Hours Before",
      "1 Day Before": "1 Day Before",
      "Custom": "Custom",
      "Reminders Activated": "Reminders Activated",
      "Reminders Deactivated": "Reminders Deactivated",
    },
  };
}
