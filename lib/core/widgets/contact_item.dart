import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../models/contact_model.dart';
import '../resources/assets/app_icon.dart';
import '../resources/strings/app_string.dart';
import '../resources/style/app_colors.dart';

class ContactItem extends StatelessWidget {
  final bool showDeleteBtn;
  final ContactModel contactModel;
  final Function() deleteItem;

  const ContactItem({
    super.key,
    this.showDeleteBtn = false,
    required this.contactModel,
    required this.deleteItem,
  });

  @override
  Widget build(BuildContext context) {
    // Check if the path looks like a local file path
    final bool isFileImage =
        contactModel.photo.startsWith('/data/') ||
        contactModel.photo.startsWith('/storage/');
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: isFileImage
                      ? Image.file(
                          File(contactModel.photo),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image),
                        )
                      : Container(
                          color: AppColors.white,
                          child: const Icon(Icons.person, size: 150),
                        ),
                ),
                Positioned(
                  left: 7,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      contactModel.name,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: .start,
              spacing: 10,
              children: [
                _buildItemInfo(
                  iconPath: AppIcon.email,
                  text: contactModel.email,
                ),
                _buildItemInfo(
                  iconPath: AppIcon.phone,
                  text: contactModel.phone,
                ),
                if (showDeleteBtn) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.red,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        elevation: 0,
                      ),
                      onPressed: deleteItem,
                      child: Row(
                        mainAxisAlignment: .center,
                        spacing: 8,
                        children: [
                          SvgPicture.asset(AppIcon.delete),
                          const Text(
                            AppString.delete,
                            style: TextStyle(fontSize: 12, fontWeight: .w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemInfo({required String iconPath, required String text}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 8,
      minLeadingWidth: 8,
      minTileHeight: 2,
      leading: SvgPicture.asset(iconPath),
      title: Text(
        text,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: AppColors.darkBlue,
          fontSize: 12,
          fontWeight: .w500,
        ),
      ),
    );
    // return Row(
    //   spacing: 8,
    //   children: [
    //     SvgPicture.asset(iconPath),
    //     Expanded(
    //       child: Text(
    //         text,
    //         overflow: TextOverflow.ellipsis,
    //         style: const TextStyle(
    //           color: AppColors.darkBlue,
    //           fontSize: 12,
    //           fontWeight: .w500,
    //         ),
    //       ),
    //     ),
    //   ],
    // );
  }
}
