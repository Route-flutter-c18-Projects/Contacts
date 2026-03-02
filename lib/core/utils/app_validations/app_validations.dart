class AppValidations {
  AppValidations._();

  static String? validateEmail(String? email) {
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (email == null || email.trim().isEmpty) {
      return 'Email is required';
    }
    if (!emailRegex.hasMatch(email)) {
      return 'Invalid email format\nhint -> example@mail.domain';
    }
    return null;
  }

  static String? validatePhone(String? phone) {
    final phoneRegex = RegExp(r'^\d{10}$');
    if (phone == null || phone.trim().isEmpty) {
      return 'Phone number is required';
    }
    if (!phoneRegex.hasMatch(phone)) {
      return 'Invalid phone number format\nhint -> 1234567890';
    }
    return null;
  }
}
