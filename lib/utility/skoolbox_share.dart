import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:workdone/models/auth_user_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class HumnavaShare {
  late AuthUserModel userModel;

  HumnavaShare(this.userModel);

  /* Future<BranchResponse> processBranchNextObject() async {
    final packageInfo = await PackageInfo.fromPlatform();
    final Map<String, dynamic> customMetadata = {
      'userId': userModel.id,
      'x-platform': 'HUMNAVA_${Platform.isAndroid ? 'ANDROID' : 'IOS'}',
      'x-app-version-name': packageInfo.version,
    };

    if (userModel.referralCode != null && userModel.referralCode!.isNotEmpty) {
      customMetadata['referralCode'] = userModel.referralCode;
    }

    FlutterBranchSdk.registerView(buo: buo);

    lp = BranchLinkProperties();
    lp.addControlParam('\$uri_redirect_mode', '1'); // Smart redirect mode

    return await FlutterBranchSdk.getShortUrl(buo: buo, linkProperties: lp);
  }*/

  Future<bool> course(dynamic courseModel) async {
    try {
      String shareText =
          '''${'Join *${courseModel.title}'}* on Pankhuri App ${courseModel.price > 0 ? 'only for *Rs. ${courseModel.price}*' : '*for FREE*'}
\n_What do you learn_
${courseModel.waModules}
\nCheckout this amazing course on Pankhuri App -

''';

      // buo = BranchUniversalObject(
      //     canonicalIdentifier: courseModel.webUrl!,
      //     contentMetadata: BranchContentMetaData()
      //       ..addCustomMetadata('type', 'course_view')
      //       ..addCustomMetadata('courseId', courseModel.id.toString()));
      //
      // BranchResponse branchResponse = await processBranchNextObject();
      //
      // if (branchResponse.success) {
      //   shareText += branchResponse.result;
      // } else {
      //   shareText += courseModel.webUrl!;
      // }

      var request =
          await HttpClient().getUrl(Uri.parse(courseModel.thumbUrlSmall));
      var response = await request.close();
      Uint8List bytes = await consolidateHttpClientResponseBytes(response);
      final Directory tempDir = await getTemporaryDirectory();
      final String tempPath = tempDir.path;
      final file =
          await File('$tempPath/${courseModel.id}.jpg').writeAsBytes(bytes);
      final List<XFile> files = [XFile(file.path)];
      Share.shareXFiles(files, text: shareText);

      return true;
    } catch (e) {
      debugPrint('error: $e');
    }

    return false;
  }

  Future<bool> courseMessage(
      String message, String courseThumbUrl, String courseId) async {
    try {
      String shareText = message;

      var request = await HttpClient().getUrl(Uri.parse(courseThumbUrl));
      var response = await request.close();
      Uint8List bytes = await consolidateHttpClientResponseBytes(response);
      final Directory tempDir = await getTemporaryDirectory();
      final String tempPath = tempDir.path;
      final file = await File('$tempPath/$courseId.jpg').writeAsBytes(bytes);
      final List<XFile> files = [XFile(file.path)];
      Share.shareXFiles(files, text: shareText);

      return true;
    } catch (e) {
      debugPrint('error: $e');
    }

    return false;
  }
}
