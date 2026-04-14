import 'package:flutter/material.dart';
import 'package:portfolio/core/app_colors.dart';

class AppTextStyles {
  // Hero Section
  static TextStyle heroTagline(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 14, 16),
        fontWeight: FontWeight.w500,
        color: AppColors.primaryColor,
        letterSpacing: 1.2,
      );

  static TextStyle heroTitle(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 32, 48),
        fontWeight: FontWeight.bold,
        color: AppColors.textColor,
        height: 1.2,
      );

  static TextStyle heroName(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 36, 56),
        fontWeight: FontWeight.bold,
        color: AppColors.textColor,
        height: 1.1,
      );

  static TextStyle heroDescription(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 14, 16),
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryTextColor,
        height: 1.6,
      );

  // Section Titles
  static TextStyle sectionTitle(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 24, 32),
        fontWeight: FontWeight.bold,
        color: AppColors.textColor,
      );

  static TextStyle sectionSubtitle(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 14, 16),
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryTextColor,
      );

  // Card Styles
  static TextStyle cardTitle(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 16, 18),
        fontWeight: FontWeight.w600,
        color: AppColors.textColor,
      );

  static TextStyle cardDescription(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 13, 14),
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryTextColor,
        height: 1.5,
      );

  // Skill List
  static TextStyle skillItem(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 13, 14),
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryTextColor,
      );

  // Button Styles
  static TextStyle buttonText(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 14, 16),
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle outlinedButtonText(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 14, 16),
        fontWeight: FontWeight.w600,
        color: AppColors.textColor,
      );

  // Navigation
  static TextStyle navItem(BuildContext context, {bool isActive = false}) =>
      TextStyle(
        fontSize: 15,
        fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
        color: isActive ? AppColors.primaryColor : AppColors.textColor,
      );

  static TextStyle logoText(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 18, 22),
        fontWeight: FontWeight.bold,
        color: AppColors.textColor,
      );

  // Experience
  static TextStyle experienceTitle(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 18, 20),
        fontWeight: FontWeight.w600,
        color: AppColors.textColor,
      );

  static TextStyle experienceCompany(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 14, 15),
        fontWeight: FontWeight.w500,
        color: AppColors.primaryColor,
      );

  static TextStyle experienceDescription(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 13, 14),
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryTextColor,
        height: 1.7,
      );

  // Footer
  static TextStyle footerTitle(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 16, 18),
        fontWeight: FontWeight.w600,
        color: AppColors.textColor,
      );

  static TextStyle footerText(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 13, 14),
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryTextColor,
      );

  static TextStyle footerLink(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 13, 14),
        fontWeight: FontWeight.normal,
        color: AppColors.secondaryTextColor,
      );

  // Progress Bar
  static TextStyle progressLabel(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 13, 14),
        fontWeight: FontWeight.w500,
        color: AppColors.textColor,
      );

  static TextStyle progressPercentage(BuildContext context) => TextStyle(
        fontSize: _responsiveFontSize(context, 12, 13),
        fontWeight: FontWeight.w600,
        color: AppColors.textColor,
      );

  // Helper for responsive font sizes
  static double _responsiveFontSize(
    BuildContext context,
    double mobile,
    double desktop,
  ) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return mobile;
    if (width < 1200) return mobile + (desktop - mobile) * 0.5;
    return desktop;
  }
}
