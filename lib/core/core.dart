import 'dart:io';

import '../core/constants.dart';

class Core {
  static String get version {
    if (Platform.isIOS) {
      return Constants.versionIos;
    }
    return Constants.versionAndroid;
  }

  static String get platform {
    if (Platform.isIOS) {
      return Constants.platformIos;
    }
    return Constants.platformAndroid;
  }

  static String get language {
    // TODO:
    return 'hi';
  }
}
