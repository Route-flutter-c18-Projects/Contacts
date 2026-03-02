import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

import '../../core/models/contact_model.dart';
import '../../core/resources/assets/app_icon.dart';
import '../../core/resources/assets/app_image.dart';
import '../../core/resources/assets/app_lottie.dart';
import '../../core/resources/strings/app_string.dart';
import '../../core/resources/style/app_colors.dart';
import '../../core/widgets/bottom_sheet/bottom_sheet_body.dart';
import '../../core/widgets/contact_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool showDeleteBtn = false;
  final List<ContactModel> contactList = [
    // const ContactModel(
    //   name: 'Leo Messi',
    //   email: 'leomessi.route@gmail.com',
    //   phone: '+200000000000',
    //   photo: AppImage.testImg,
    // ),
    // const ContactModel(
    //   name: 'Leo Messi',
    //   email: 'leomessi.route@gmail.com',
    //   phone: '+200000000000',
    //   photo: AppImage.testImg,
    // ),
    // const ContactModel(
    //   name: 'Leo Messi',
    //   email: 'leomessi.route@gmail.com',
    //   phone: '+200000000000',
    //   photo: AppImage.testImg,
    // ),
    // const ContactModel(
    //   name: 'Leo Messi',
    //   email: 'leomessi.route@gmail.com',
    //   phone: '+200000000000',
    //   photo: AppImage.testImg,
    // ),
    // const ContactModel(
    //   name: 'Leo Messi',
    //   email: 'leomessi.route@gmail.com',
    //   phone: '+200000000000',
    //   photo: AppImage.testImg,
    // ),
  ];

  void deleteContact(int index) {
    setState(() {
      contactList.removeAt(index);
      if (contactList.isEmpty) {
        showDeleteBtn = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final sizeWidth = MediaQuery.sizeOf(context).width;
    final sizeHeight = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          AppImage.appBarLogo,
          fit: BoxFit.cover,
          width: sizeWidth * 0.35,
        ),
        toolbarHeight: sizeHeight * 0.1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: contactList.isEmpty
            ? Column(
                crossAxisAlignment: .stretch,
                children: [
                  Lottie.asset(AppLottie.emptyList, height: sizeHeight * 0.3),
                  Text(
                    AppString.noContacts,
                    textAlign: .center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              )
            : GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.6,
                ),
                shrinkWrap: true,
                itemCount: contactList.length,
                itemBuilder: (context, index) => ContactItem(
                  showDeleteBtn: showDeleteBtn,
                  contactModel: contactList[index],
                  deleteItem: () => deleteContact(index),
                ),
              ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 8,
        children: [
          if (contactList.isNotEmpty)
            FloatingActionButton(
              tooltip: 'Delete Contacts',
              onPressed: () => setState(() => showDeleteBtn = !showDeleteBtn),
              backgroundColor: AppColors.red,
              child: SvgPicture.asset(AppIcon.delete),
            ),
          if (contactList.length < 6)
            FloatingActionButton(
              tooltip: 'Add New Contact',
              onPressed: () async {
                await showModalBottomSheet(
                  isScrollControlled: true,
                  context: context,
                  builder: (BuildContext context) {
                    return BottomSheetBody(contacts: contactList);
                  },
                );
                setState(() {});
              },
              child: const Icon(Icons.add),
            ),
        ],
      ),
    );
  }
}
