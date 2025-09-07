import 'package:flutter/material.dart';

import '../../../injection_container.dart';

class MyColors {
  static const Color backGround = Color(0xFFFFFBEE);
  static const Color main = Color(0xffE95000);
  static const Color textColor = Color(0xFF000000);
  static const Color errorColor = Color(0xFFEF0F0F);
  static const Color whiteColor = Color(0xFFFFFFFF);

  // shared
  static Color review = const Color(0xffFFA534);
}

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color backGround;
  final Color main;
  final Color textColor;
  final Color whiteColor;
  final Color errorColor;
  final Color review;

  const AppColors({
    required this.backGround,
    required this.main,
    required this.textColor,
    required this.whiteColor,
    required this.errorColor,
    required this.review,
  });

  @override
  AppColors copyWith({
    Color? backGround,
    Color? main,
    Color? textColor,
    Color? whiteColor,
    Color? errorColor,
    Color? review,
  }) {
    return AppColors(
      backGround: backGround ?? this.backGround,
      main: main ?? this.main,
      textColor: textColor ?? this.textColor,
      whiteColor: whiteColor ?? this.whiteColor,
      errorColor: errorColor ?? this.errorColor,
      review: review ?? this.review,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors> other, double t) {
    if (other is! AppColors) {
      return this;
    }
    final appColors = AppColors(
      backGround: Color.lerp(backGround, other.backGround, t) ?? backGround,
      main: Color.lerp(main, other.main, t) ?? main,
      textColor: Color.lerp(textColor, other.textColor, t) ?? textColor,
      whiteColor: Color.lerp(whiteColor, other.whiteColor, t) ?? whiteColor,
      errorColor: Color.lerp(errorColor, other.errorColor, t) ?? errorColor,
      review: Color.lerp(review, other.review, t) ?? review,
    );
    ServiceLocator.injectAppColors(appColors: appColors);
    return appColors;
  }
}
