# 📇 Contacts App

A Flutter mobile application that lets you manage a personal contacts list with a clean, dark-themed UI. Users can add up to 6 contacts, pick a profile photo from the camera or gallery, and delete contacts with ease.

---

## ✨ Features

- **Add Contacts** — Open a bottom sheet form to enter a contact's name, email, and phone number.
- **Photo Picker** — Choose a profile photo from the device gallery or capture one with the camera.
- **Contact Grid** — Contacts are displayed in a responsive 2-column grid.
- **Delete Mode** — Toggle delete mode to remove individual contacts.
- **Empty State** — A Lottie animation is shown when the contact list is empty.
- **Validation** — Email and phone fields are validated before saving.
- **Dark Theme** — Fully custom dark theme using Material 3 with a navy-blue and gold color palette.
- **Contact Limit** — A maximum of 6 contacts can be added at once.

---

## 🗂️ Project Structure

```
lib/
├── main.dart                          # App entry point
├── core/
│   ├── models/
│   │   └── contact_model.dart         # Contact data model
│   ├── resources/
│   │   ├── assets/
│   │   │   ├── app_icon.dart          # SVG icon paths
│   │   │   ├── app_image.dart         # Image asset paths
│   │   │   └── app_lottie.dart        # Lottie animation paths
│   │   ├── strings/
│   │   │   └── app_string.dart        # App-wide string constants
│   │   └── style/
│   │       ├── app_colors.dart        # Color palette
│   │       ├── app_text_style.dart    # Text styles
│   │       └── app_theme.dart         # Dark theme configuration
│   ├── utils/
│   │   ├── app_validations/
│   │   │   └── app_validations.dart   # Email & phone validators
│   │   └── image_picker/
│   │       └── image_picker_manager.dart # Gallery & camera picker logic
│   └── widgets/
│       ├── bottom_sheet/
│       │   └── bottom_sheet_body.dart # Add-contact form bottom sheet
│       ├── text_field/
│       │   ├── custom_text_field_widget.dart
│       │   └── custom_text_form_field_widget.dart
│       └── contact_item.dart          # Single contact card widget
└── ui/
    └── home/
        └── home_screen.dart           # Main screen with grid & FABs
```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| [`google_fonts`](https://pub.dev/packages/google_fonts) | ^8.0.2 | Inter font family |
| [`flutter_native_splash`](https://pub.dev/packages/flutter_native_splash) | ^2.4.7 | Native splash screen |
| [`flutter_svg`](https://pub.dev/packages/flutter_svg) | ^2.2.3 | SVG icon rendering |
| [`lottie`](https://pub.dev/packages/lottie) | ^3.3.2 | Lottie animations |
| [`image_picker`](https://pub.dev/packages/image_picker) | ^1.2.1 | Camera & gallery access |

---

## 🎨 Design

| Token | Value |
|---|---|
| **Primary Background** | `#29384D` (Dark Blue) |
| **Accent / Gold** | `#FFF1D4` |
| **Danger / Red** | `#FF5252` |
| **Font** | Inter (Google Fonts) |
| **Theme Mode** | Dark |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `^3.10.8`
- Android Studio / Xcode (for device/emulator)

### Run the app

```bash
flutter pub get
flutter run
```

---

## 📱 Screens

### Home Screen
- Displays all contacts in a **2-column grid**.
- Shows an **empty-state Lottie animation** when no contacts exist.
- **FAB (gold)** — Add a new contact (visible when fewer than 6 contacts).
- **FAB (red)** — Toggle delete mode (visible when at least 1 contact exists).

### Add Contact Bottom Sheet
- Pick a profile image from the **gallery** or **camera** via an `AlertDialog`.
- Fill in **Name**, **Email**, and **Phone** fields.
- Email and phone are validated before the contact is saved.
- The Egyptian phone prefix (`+20`) is automatically prepended.

---

## 📁 Assets

```
assets/
├── icons/
│   ├── delete.svg
│   ├── email.svg
│   └── Phone_call.svg
├── images/
│   ├── app_bar_logo.png
│   └── img_reel_1.png
└── lottie/
    ├── empty_list.json
    └── image_picker.json
```

---

## 📄 License

This project is for educational purposes as part of the **Route Flutter Course — Assignment 4**.
