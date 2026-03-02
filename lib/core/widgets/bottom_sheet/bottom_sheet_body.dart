import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../models/contact_model.dart';
import '../../resources/assets/app_lottie.dart';
import '../../resources/strings/app_string.dart';
import '../../resources/style/app_colors.dart';
import '../../utils/app_validations/app_validations.dart';
import '../../utils/image_picker/image_picker_manager.dart';
import '../text_field/custom_text_field_widget.dart';
import '../text_field/custom_text_form_field_widget.dart';

class BottomSheetBody extends StatefulWidget {
  final List<ContactModel> contacts;

  const BottomSheetBody({super.key, required this.contacts});

  @override
  State<BottomSheetBody> createState() => _BottomSheetBodyState();
}

class _BottomSheetBodyState extends State<BottomSheetBody> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  String? imagePath;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _emailCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
    imagePath = null;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future pickImageGallery() async {
    final image = await ImagePickerManager.pickFromGallery();
    setState(() {
      imagePath = image;
    });
  }

  Future<void> pickImageCamera() async {
    final image = await ImagePickerManager.pickFromCamera();
    setState(() {
      imagePath = image;
    });
  }

  void _showPicker({required BuildContext context}) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          content: const Text('Please select the image source.'),
          actions: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text(AppString.photoLibrary),
              onTap: () {
                pickImageGallery();
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text(AppString.camera),
              onTap: () {
                pickImageCamera();
                Navigator.of(context).pop();
              },
            ),
            // TextButton(
            //   onPressed: () => Navigator.pop(context, 'Cancel'),
            //   child: const Text('Cancel'),
            // ),
            // TextButton(
            //   onPressed: () => Navigator.pop(context, 'OK'),
            //   child: const Text('OK'),
            // ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizeWidth = MediaQuery.sizeOf(context).width;
    final sizeHeight = MediaQuery.sizeOf(context).height;
    return SafeArea(
      minimum: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Wrap(
        children: [
          Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 8,
                crossAxisAlignment: .stretch,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      GestureDetector(
                        onTap: () => _showPicker(context: context),
                        child: Container(
                          width: sizeWidth * 0.35,
                          height: sizeHeight * 0.16,
                          alignment: .center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: BoxBorder.all(color: AppColors.gold),
                            image: imagePath != null
                                ? DecorationImage(
                                    image: FileImage(File(imagePath!)),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: imagePath == null
                              ? Lottie.asset(AppLottie.imagePicker, fit: .fill)
                              : null,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            CustomTextFieldWidget.name(controller: _nameCtrl),
                            CustomTextFieldWidget.email(controller: _emailCtrl),
                            CustomTextFieldWidget.phone(controller: _phoneCtrl),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  CustomTextFormFieldWidget.name(controller: _nameCtrl),
                  CustomTextFormFieldWidget.email(
                    controller: _emailCtrl,
                    validator: AppValidations.validateEmail,
                  ),
                  CustomTextFormFieldWidget.phone(
                    controller: _phoneCtrl,
                    validator: AppValidations.validatePhone,
                  ),
                  ElevatedButton(
                    child: const Text(AppString.enterUser),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        widget.contacts.add(
                          ContactModel(
                            name: _nameCtrl.text.isEmpty
                                ? AppString.noName
                                : _nameCtrl.text,
                            email: _emailCtrl.text,
                            phone: '${AppString.prefixEgy}${_phoneCtrl.text}',
                            photo: imagePath ?? '',
                          ),
                        );
                        Navigator.pop(context);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
