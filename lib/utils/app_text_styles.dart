import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Main title fonts (App Bar / Section headers)
  static TextStyle headerTitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
      letterSpacing: -0.2,
    );
  }

  static TextStyle appBarTitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
      letterSpacing: 0.2,
    );
  }
  
  static TextStyle appBarSubTitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: AppColors.textGrey,
      letterSpacing: 0.1,
    );
  }

  static TextStyle sectionTitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w800,
      color: AppColors.textPrimary,
      letterSpacing: -0.3,
    );
  }
  
  static TextStyle cardHeaderTitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: -0.2,
    );
  }

  // Label and item styles
  static TextStyle gridItemLabel(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 11.5,
      fontWeight: FontWeight.w500,
      color: AppColors.textGrey,
      height: 1.25,
    );
  }

  static TextStyle activeLinkLabel(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 12.5,
      fontWeight: FontWeight.bold,
      color: AppColors.paytmBlue,
    );
  }

  static TextStyle bodyText(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.normal,
      color: AppColors.textSecondary,
    );
  }

  static TextStyle chipText(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    );
  }
  
  static TextStyle buttonText(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 15,
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
      letterSpacing: 0.5,
    );
  }

  static TextStyle bannerTitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 19,
      fontWeight: FontWeight.w900,
      color: AppColors.textDark,
      letterSpacing: -0.4,
    );
  }

  static TextStyle bannerSubtitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: const Color(0xCC1A1A1A),
    );
  }

  static TextStyle promoTitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    );
  }

  static TextStyle promoSubtitle(BuildContext context) {
    return GoogleFonts.inter(
      fontSize: 10.5,
      fontWeight: FontWeight.w500,
      color: AppColors.textSecondary,
    );
  }
}
