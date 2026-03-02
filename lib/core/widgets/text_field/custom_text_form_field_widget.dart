import 'package:flutter/material.dart';

import '../../resources/strings/app_string.dart';

class CustomTextFormFieldWidget extends StatelessWidget {
  final String? Function(String?)? validator;
  final String? hintText;
  final int? maxNumber;
  final TextInputType? keyboardType;
  final TextEditingController? controller;

  const CustomTextFormFieldWidget.name({
    super.key,
    this.validator,
    this.hintText = AppString.enterUserName,
    this.maxNumber,
    this.keyboardType = .name,
    this.controller,
  });

  const CustomTextFormFieldWidget.email({
    super.key,
    this.validator,
    this.hintText = AppString.enterUserEmail,
    this.maxNumber,
    this.keyboardType = .emailAddress,
    this.controller,
  });

  const CustomTextFormFieldWidget.phone({
    super.key,
    this.validator,
    this.hintText = AppString.enterUserPhone,
    this.maxNumber = 10,
    this.keyboardType = .phone,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      keyboardType: keyboardType,
      maxLength: maxNumber,
      decoration: InputDecoration(hintText: hintText),
    );
  }
}
