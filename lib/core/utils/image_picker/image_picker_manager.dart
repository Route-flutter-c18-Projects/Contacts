import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerManager {
  ImagePickerManager._();
  static Future<String?> _fetchImage(ImageSourceProvider provider) async {
    return switch (provider) {
      GalleryImageProvider() => await provider.pick(),
      CameraImageProvider() => await provider.pick()
    };
  }

  static Future<String?> pickFromGallery() =>
      _fetchImage(GalleryImageProvider());

  static Future<String?> pickFromCamera() => _fetchImage(CameraImageProvider());
}

sealed class ImageSourceProvider {
  Future<String?> pick();
}

class GalleryImageProvider implements ImageSourceProvider {
  final ImagePicker _picker = ImagePicker();

  @override
  Future<String?> pick() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        return image.path;
      }
    } catch (e) {
      if (kDebugMode) {
        log('Error picking image from gallery: $e', name: 'IMAGE_PICKER');
      }
    }
    return null;
  }
}

class CameraImageProvider implements ImageSourceProvider {
  final ImagePicker _picker = ImagePicker();

  @override
  Future<String?> pick() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        return image.path;
      }
    } catch (e) {
      if (kDebugMode) {
        log('Error picking image from camera: $e', name: 'IMAGE_PICKER');
      }
    }
    return null;
  }
}
