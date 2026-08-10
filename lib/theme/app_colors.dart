import 'package:flutter/material.dart';

/// Colors converted 1:1 from the Lovable reference design (oklch → sRGB),
/// so the Flutter app visually matches the original design exactly.
class AppColors {
  AppColors._();

  // Light theme
  static const lightBackground = Color(0xFFF5F7FA);
  static const lightForeground = Color(0xFF0F1926);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightPrimary = Color(0xFF1069DA);
  static const lightPrimaryForeground = Color(0xFFFCFEFF);
  static const lightPrimarySoft = Color(0xFFE2F0FF);
  static const lightSecondary = Color(0xFFEFF4F8);
  static const lightSecondaryForeground = Color(0xFF212E42);
  static const lightMuted = Color(0xFFF1F4F8);
  static const lightMutedForeground = Color(0xFF616D7D);
  static const lightAccent = Color(0xFFE4EFFF);
  static const lightAccentForeground = Color(0xFF184687);
  static const lightDestructive = Color(0xFFDE1F22);
  static const lightDestructiveForeground = Color(0xFFFAFCFE);
  static const lightSuccess = Color(0xFF0FA05C);
  static const lightSuccessForeground = Color(0xFFFAFCFE);
  static const lightWarning = Color(0xFFDF911A);
  static const lightWarningForeground = Color(0xFF311D03);
  static const lightBorder = Color(0xFFDEE4EB);
  static const lightInput = Color(0xFFD8DFE7);
  static const lightSidebar = Color(0xFFFFFFFF);
  static const lightSidebarForeground = Color(0xFF242E3D);

  // Dark theme
  static const darkBackground = Color(0xFF020618);
  static const darkForeground = Color(0xFFF8FAFC);
  static const darkCard = Color(0xFF0F172B);
  static const darkPrimary = Color(0xFFE2E8F0);
  static const darkPrimaryForeground = Color(0xFF0F172B);
  static const darkSecondary = Color(0xFF1D293D);
  static const darkSecondaryForeground = Color(0xFFF8FAFC);
  static const darkMuted = Color(0xFF1D293D);
  static const darkMutedForeground = Color(0xFF90A1B9);
  static const darkAccent = Color(0xFF1D293D);
  static const darkAccentForeground = Color(0xFFF8FAFC);
  static const darkDestructive = Color(0xFFFF6467);
  static const darkDestructiveForeground = Color(0xFFF8FAFC);
  static const darkBorder = Color(0x1AFFFFFF); // white @ 10% opacity
  static const darkInput = Color(0x26FFFFFF); // white @ 15% opacity
  static const darkSidebar = Color(0xFF0F172B);
  static const darkSidebarForeground = Color(0xFFF8FAFC);

  // Success/warning don't have distinct dark values in the source — reuse light
  static const darkSuccess = lightSuccess;
  static const darkSuccessForeground = lightSuccessForeground;
  static const darkWarning = lightWarning;
  static const darkWarningForeground = lightWarningForeground;
}