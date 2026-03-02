import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyle {
  AppTextStyle._();

  static const titleLarge = TextStyle(
    fontSize: 20,
    fontWeight: .w500,
    color: AppColors.gold,
  );
  static const titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: .w500,
    color: AppColors.gold,
  );
  static const titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: .w500,
    color: AppColors.darkBlue,
  );
  static const bodySmall = TextStyle(fontSize: 10, color: AppColors.gold);

  static final hint = titleMedium.copyWith(fontWeight: .normal);
  static const error = TextStyle(
    fontSize: 12,
    fontWeight: .w500,
    color: AppColors.red,
  );
}
