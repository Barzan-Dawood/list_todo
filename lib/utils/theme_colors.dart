import 'package:flutter/material.dart';

class ThemeColors {
  // Light theme colors - clean and modern
  static const Color lightBackground = Color(0xFFFAFBFC);
  static const Color lightCardBackground = Colors.white;
  static const Color lightIncompleteTask = Color(0xFFE3F2FD);
  static const Color lightCompletedTask = Color(0xFFE8F5E8);
  static const Color lightPrimary = Color(0xFF6366F1);
  static const Color lightPrimaryGradient = Color(0xFF8B5CF6);
  static const Color lightTextPrimary = Color(0xFF1F2937);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightTextTertiary = Color(0xFF9CA3AF);
  static const Color lightDivider = Color(0xFFE5E7EB);
  static const Color lightAccent = Color(0xFF10B981);
  static const Color lightWarning = Color(0xFFF59E0B);
  static const Color lightError = Color(0xFFEF4444);
  static const Color lightSuccess = Color(0xFF059669);
  static const Color lightInfo = Color(0xFF3B82F6);

  // Dark theme colors - elegant and easy on eyes
  static const Color darkBackground = Color(0xFF111827);
  static const Color darkCardBackground = Color(0xFF1F2937);
  static const Color darkIncompleteTask = Color(0xFF1E3A8A);
  static const Color darkCompletedTask = Color(0xFF065F46);
  static const Color darkPrimary = Color(0xFF8B5CF6);
  static const Color darkPrimaryGradient = Color(0xFFA855F7);
  static const Color darkTextPrimary = Color(0xFFF9FAFB);
  static const Color darkTextSecondary = Color(0xFFD1D5DB);
  static const Color darkTextTertiary = Color(0xFF9CA3AF);
  static const Color darkDivider = Color(0xFF374151);
  static const Color darkAccent = Color(0xFF34D399);
  static const Color darkWarning = Color(0xFFFBBF24);
  static const Color darkError = Color(0xFFF87171);
  static const Color darkSuccess = Color(0xFF6EE7B7);
  static const Color darkInfo = Color(0xFF60A5FA);

  // Helper methods for theme-aware colors
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBackground
        : lightBackground;
  }

  static Color getCardBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCardBackground
        : lightCardBackground;
  }

  static Color getIncompleteTaskColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkIncompleteTask
        : lightIncompleteTask;
  }

  static Color getCompletedTaskColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCompletedTask
        : lightCompletedTask;
  }

  static Color getTextPrimaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextPrimary
        : lightTextPrimary;
  }

  static Color getTextSecondaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextSecondary
        : lightTextSecondary;
  }

  static Color getTextTertiaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextTertiary
        : lightTextTertiary;
  }

  static Color getDividerColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkDivider
        : lightDivider;
  }

  static Color getPrimaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkPrimary
        : lightPrimary;
  }

  static Color getPrimaryGradientColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkPrimaryGradient
        : lightPrimaryGradient;
  }

  static Color getAccentColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkAccent
        : lightAccent;
  }

  static Color getWarningColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkWarning
        : lightWarning;
  }

  static Color getErrorColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkError
        : lightError;
  }

  static Color getSuccessColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkSuccess
        : lightSuccess;
  }

  static Color getInfoColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkInfo
        : lightInfo;
  }

  // Utility methods for shadows and inputs
  static Color getShadowColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.black.withOpacity(0.3)
        : Colors.black.withOpacity(0.06);
  }

  static Color getInputBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF374151)
        : const Color(0xFFF9FAFB);
  }

  static Color getInputBorderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF4B5563)
        : const Color(0xFFE5E7EB);
  }

  // Beautiful gradients
  static LinearGradient getBackgroundGradient(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        getBackgroundColor(context),
        getPrimaryColor(context).withOpacity(0.03),
      ],
    );
  }

  static LinearGradient getCardGradient(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        getCardBackgroundColor(context),
        getCardBackgroundColor(context).withOpacity(0.98),
      ],
    );
  }

  static LinearGradient getButtonGradient(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [getPrimaryColor(context), getPrimaryGradientColor(context)],
    );
  }

  static LinearGradient getHeaderGradient(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        getPrimaryColor(context).withOpacity(0.9),
        getPrimaryGradientColor(context).withOpacity(0.8),
        getPrimaryColor(context).withOpacity(0.7),
      ],
      stops: const [0.0, 0.5, 1.0],
    );
  }

  // Alternative beautiful header gradients
  static LinearGradient getHeaderGradientVariant1(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        getPrimaryColor(context),
        getPrimaryGradientColor(context),
        getAccentColor(context).withOpacity(0.3),
      ],
      stops: const [0.0, 0.7, 1.0],
    );
  }

  static LinearGradient getHeaderGradientVariant2(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFF667eea),
        const Color(0xFF764ba2),
        const Color(0xFFf093fb),
        const Color(0xFFf5576c),
      ],
      stops: const [0.0, 0.3, 0.7, 1.0],
    );
  }

  static LinearGradient getHeaderGradientVariant3(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFF4facfe),
        const Color(0xFF00f2fe),
        const Color(0xFF43e97b),
        const Color(0xFF38f9d7),
      ],
      stops: const [0.0, 0.3, 0.7, 1.0],
    );
  }

  static LinearGradient getHeaderGradientVariant4(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFFfa709a),
        const Color(0xFFfee140),
        const Color(0xFFa8edea),
        const Color(0xFFfed6e3),
      ],
      stops: const [0.0, 0.3, 0.7, 1.0],
    );
  }

  static LinearGradient getTaskGradient(
    BuildContext context,
    bool isCompleted,
  ) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        isCompleted
            ? getCompletedTaskColor(context)
            : getIncompleteTaskColor(context),
        isCompleted
            ? getCompletedTaskColor(context).withOpacity(0.9)
            : getIncompleteTaskColor(context).withOpacity(0.9),
      ],
    );
  }
}
