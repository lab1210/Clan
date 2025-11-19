import 'package:flutter/material.dart';
import 'package:my_clan/theme/colors.dart';

final ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: Colors.white,
  textTheme: const TextTheme(
    titleMedium: TextStyle(
      fontSize: 16,
      fontFamily: 'Montserrat',
      color: AppColors.kBlack,
      fontWeight: FontWeight.w500,
      height: 1,
    ),
  ),
  fontFamily: 'Montserrat',
  buttonTheme: ButtonThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.0),
    ),
    buttonColor: AppColors.kPrimaryGreen,
    textTheme: ButtonTextTheme.primary,
  ),
  // elevatedButtonTheme: ElevatedButtonThemeData(
  //   style: ButtonStyle(
  //     backgroundColor: WidgetStateProperty.resolveWith<Color>(
  //       (states) => states.contains(WidgetState.disabled)
  //           ? AppColors.kgrey
  //           : AppColors.kprimary,
  //     ),
  //     shape: WidgetStateProperty.all<OutlinedBorder>(
  //       RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(6),
  //       ),
  //     ),
  //     foregroundColor: WidgetStateProperty.all<Color>(AppColors.kwhite),
  //     minimumSize: WidgetStateProperty.all<Size>(const Size(208, 50)),
  //     textStyle: WidgetStateProperty.all<TextStyle>(
  //       TextStyle(
  //         color: AppColors.kred,
  //         fontSize: getResponsiveFont(16),
  //         fontWeight: FontWeight.w500,
  //       ),
  //     ),
  //   ),
  // ),
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.green,
  ),
  visualDensity: VisualDensity.adaptivePlatformDensity,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.kWhite,
    shadowColor: Colors.transparent,
    surfaceTintColor: AppColors.kWhite,
    titleTextStyle: TextStyle(
      color: AppColors.kBlack,
      fontSize: 16,
      fontFamily: 'Montserrat',
      fontWeight: FontWeight.w400,
      height: 0,
    ),
  ),
  useMaterial3: false,
);
