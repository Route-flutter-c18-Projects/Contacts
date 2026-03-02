import 'package:flutter/material.dart';

import 'core/resources/style/app_theme.dart';
import 'ui/home/home_screen.dart';

void main() {
  runApp(const ContactsApp());
}

class ContactsApp extends StatelessWidget {
  const ContactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      themeMode: .dark,
      home: const HomeScreen(),
    );
  }

}

