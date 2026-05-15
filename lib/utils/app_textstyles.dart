import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles{
  static const TextStyle headerText = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    fontFamily: 'PlusJakartaSans',
      letterSpacing: 0,
    height: 1.2,
    color: AppColors.lightblack
  );
  static const TextStyle sectionTitle = TextStyle(
    fontFamily: 'PlusJakartaSans',
        fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );
  static const TextStyle tabText = TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.lightblack,
  );
static const TextStyle bodyText = TextStyle(
fontFamily: 'PlusJakartaSans',
fontSize: 16,
fontWeight: FontWeight.w500,
color: AppColors.black,
);
  static const TextStyle smallText = TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.lightgrey,
  );
  static const TextStyle buttonText = TextStyle(
    fontFamily: 'PlusJakartaSans',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );
}