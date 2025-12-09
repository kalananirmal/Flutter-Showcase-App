/// A class that contains the paths to various image assets used in the app.
///
/// How to define a new image:
/// 1. Add the image to the assets/images folder.
///  - Example: assets/images/logo.png
/// 2. Add the image path to this file.
///  - Example: static const String logo = 'assets/images/logo.png';
/// 3. Use the image in the app.
///  - Example: Image.asset(AppImages.logo)
///
class AppImages {
  AppImages._();

  ///PNG Images
  static String appLogoTem = 'assets/png/ic_signup_logo.png';

  /// SVG Images
  static const String icStartExploring = 'assets/svg/ic_start_exploring.svg';
  static const String icFacebook = 'assets/svg/ic_facebook.svg';
  static const String icGoogle = 'assets/svg/ic_google.svg';
  static const String icApple = 'assets/svg/ic_apple.svg';
  static const String icCustomer = 'assets/svg/ic_customer.svg';
  static const String icDeliverPartner = 'assets/svg/ic_deliver_partner.svg';
}
