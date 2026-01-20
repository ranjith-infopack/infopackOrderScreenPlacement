class Constants {
  Constants._();

  static const apiBaseUrl = 'https://api.v2.pankhuri.co';

  static const String versionAndroid = '36'; // Android
  static const String versionIos = '36'; // iOS

  // platform constants for APIs
  static const String platformAndroid = '4';
  static const String platformIos = '3';
  static const String unknownErrorMessage = 'Something went wrong. Please try again.';
}

/* SOP for releasing
1. Update the apiBaseUrl in Constants.apiBaseUrl
2. Update the version and code in pubspec.yaml
3. Update the versionAndroid in Constants.versionAndroid
4. Update the versionIos in Constants.versionIos
5. Update the mixpanelKey in Constants.mixpanelKey
6. Check for truecaller_partner_key, facebook_app_id, fb_login_protocol_scheme in values/strings.xml for production
7. Check for truecaller_partner_key, facebook_app_id in info.plist
8. Check whether all plugins are working in release build - Image Cropper, Agora, FB, etc
9. To run the app in release environment `flutter run --release`
10. To generate apk `flutter build apk --release`
11. Generate the bundled release `flutter build appbundle --release`
12. Enable firebase crashlytics for Android release as it's not working for iOS
*/
