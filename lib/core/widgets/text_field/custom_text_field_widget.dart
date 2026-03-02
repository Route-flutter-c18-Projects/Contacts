import 'package:flutter/material.dart';

import '../../resources/strings/app_string.dart';

class CustomTextFieldWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? prefixText;

  const CustomTextFieldWidget.name({
    super.key,
    this.controller,
    this.hintText = AppString.userName,
    this.prefixText,
  });

  const CustomTextFieldWidget.email({
    super.key,
    this.controller,
    this.hintText = AppString.email,
    this.prefixText,
  });

  const CustomTextFieldWidget.phone({
    super.key,
    this.controller,
    this.hintText = AppString.phone,
    this.prefixText = AppString.prefixEgy,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      enabled: false,
      controller: controller,
      // style: const TextStyle(color: AppColors.gold),
      decoration: InputDecoration(
        hintText: hintText,
        contentPadding: EdgeInsets.zero,
        prefixText: prefixText,
      ),
    );
  }
}
