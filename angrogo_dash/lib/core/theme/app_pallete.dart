import 'package:flutter/material.dart';

class AppPallete {
  // Culori de bază
  static const Color backgroundColor = Color.fromRGBO(24, 24, 32, 1);
  static const Color gradient1 = Color.fromRGBO(50, 47, 230, 1);
  static const Color gradient2 = Color.fromRGBO(79, 136, 206, 1);
  static const Color gradient3 = Color.fromRGBO(255, 159, 124, 1);
  static const Color borderColor = Color.fromRGBO(52, 51, 67, 1);

  // Culori standard
  static const Color whiteColor = Colors.white;
  static const Color greyColor = Colors.grey;
  static const Color errorColor = Colors.redAccent;
  static const Color transparentColor = Colors.transparent;

  // Culori noi adăugate
  static const Color successColor = Colors.green;
  static const Color warningColor = Colors.orange;
  static const Color infoColor = Colors.blue;
  static const Color primaryColor = gradient1;
  static const Color secondaryColor = gradient2;
  static const Color accentColor = gradient3;

  // Culori pentru text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.grey;
  static const Color textMuted = Color.fromRGBO(128, 128, 128, 1);

  // Culori pentru stări
  static const Color loadingColor = Colors.blue;
  static const Color completedColor = Colors.green;
  static const Color failedColor = Colors.red;
  static const Color idleColor = Colors.grey;

  // Culori pentru notificări
  static const Color notificationColor = Colors.red;
  static const Color messageColor = Colors.blue;

  // Culori pentru carduri și containere
  static const Color cardBackground = Color.fromRGBO(32, 32, 40, 1);
  static const Color cardBorder = Color.fromRGBO(60, 59, 75, 1);
  static const Color cardHover = Color.fromRGBO(40, 40, 48, 1);

  // Culori pentru butoane
  static const Color buttonPrimary = gradient1;
  static const Color buttonSecondary = gradient2;
  static const Color buttonDisabled = Color.fromRGBO(80, 80, 80, 1);
  static const Color buttonHover = Color.fromRGBO(60, 57, 250, 1);

  // Culori pentru input fields
  static const Color inputBackground = Color.fromRGBO(40, 40, 48, 1);
  static const Color inputBorder = Color.fromRGBO(70, 69, 85, 1);
  static const Color inputFocus = gradient1;
  static const Color inputError = Colors.red;
  static const Color inputSuccess = Colors.green;

  // Culori pentru sidebar și navigare
  static const Color sidebarBackground = Color.fromRGBO(20, 20, 28, 1);
  static const Color sidebarBorder = Color.fromRGBO(45, 44, 60, 1);
  static const Color sidebarHover = Color.fromRGBO(30, 30, 38, 1);
  static const Color sidebarActive = gradient1;

  // Culori pentru tabel
  static const Color tableHeader = Color.fromRGBO(35, 35, 43, 1);
  static const Color tableRow = Color.fromRGBO(28, 28, 36, 1);
  static const Color tableRowHover = Color.fromRGBO(32, 32, 40, 1);
  static const Color tableBorder = Color.fromRGBO(50, 49, 65, 1);

  // Culori pentru chart-uri și grafice
  static const Color chartLine1 = gradient1;
  static const Color chartLine2 = gradient2;
  static const Color chartLine3 = gradient3;
  static const Color chartArea = Color.fromRGBO(50, 47, 230, 0.1);
  static const Color chartGrid = Color.fromRGBO(60, 59, 75, 0.3);

  // Culori pentru status indicators
  static const Color statusOnline = Colors.green;
  static const Color statusOffline = Colors.red;
  static const Color statusPending = Colors.orange;
  static const Color statusWarning = Colors.yellow;

  // Culori pentru badges și tags
  static const Color badgePrimary = gradient1;
  static const Color badgeSecondary = gradient2;
  static const Color badgeSuccess = Colors.green;
  static const Color badgeWarning = Colors.orange;
  static const Color badgeError = Colors.red;
  static const Color badgeInfo = Colors.blue;

  // Culori pentru shadows și overlays
  static const Color shadowColor = Color.fromRGBO(0, 0, 0, 0.3);
  static const Color overlayColor = Color.fromRGBO(0, 0, 0, 0.5);
  static const Color backdropColor = Color.fromRGBO(0, 0, 0, 0.7);

  // Culori pentru scrollbar
  static const Color scrollbarTrack = Color.fromRGBO(40, 40, 48, 1);
  static const Color scrollbarThumb = Color.fromRGBO(70, 69, 85, 1);
  static const Color scrollbarHover = Color.fromRGBO(90, 89, 105, 1);
}
