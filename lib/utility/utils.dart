import 'dart:developer';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as ul;
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {
  static double getAspectRatio(BuildContext context, {double? matchValue}) {
    if (matchValue != null) {
      return MediaQuery.of(context).size.width /
          (MediaQuery.of(context).size.height -
              (MediaQuery.of(context).padding.top + matchValue));
    } else {
      return MediaQuery.of(context).size.width /
          (MediaQuery.of(context).size.height -
              (MediaQuery.of(context).padding.top));
    }
  }

  static void logError(String code, String message) =>
      log('Error: $code\nError Message: $message');

  static String timestamp() => DateTime.now().millisecondsSinceEpoch.toString();

  static List<String> splitMethod(String uri) {
    List<String> idPwd = [];
    var parts = uri.split("/");
    for (int i = 0; i < parts.length; i++) {
      if (parts[i].contains("?")) {
        var newParts = parts[i].split("?");
        var meetingId = newParts[0];
        var pwd = newParts[1].replaceAll("pwd=", "");
        idPwd.add(meetingId);
        idPwd.add(pwd);
      }
    }
    return idPwd;
  }

  static Future<void> deleteCacheDir() async {
    Directory tempDir = await getTemporaryDirectory();
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  }

  static Future<void> deleteAppDir() async {
    Directory appDocDir = await getApplicationDocumentsDirectory();
    if (appDocDir.existsSync()) {
      appDocDir.deleteSync(recursive: true);
    }
  }

  static String convertToAgo(DateTime input) {
    Duration diff = DateTime.now().difference(input);

    if (diff.inDays >= 1) {
      return '${diff.inDays}d';
    } else if (diff.inHours >= 1) {
      return '${diff.inHours}h';
    } else if (diff.inMinutes >= 1) {
      return '${diff.inMinutes}m';
    } else if (diff.inSeconds >= 1) {
      return '${diff.inSeconds}s';
    } else {
      return 'Just now';
    }
  }

  static Future<bool> launchUrl(BuildContext context, String url,
      {Map<String, String>? params, bool webView = false}) async {
    if (await ul.canLaunchUrl(Uri.parse(url))) {
      // if (params != null) {
      //   params['platform'] = Core.platform;
      // }
      //
      final Uri launchUri = Uri(
        queryParameters: params, // ?? {'platform': Core.platform},
      );

      return ul.launchUrl(Uri.parse('$url?${launchUri.query}'),
          webViewConfiguration:
              const WebViewConfiguration(enableJavaScript: true),
          mode: LaunchMode.inAppWebView);
    } else {
      debugPrint('Cannot launch $url');
      return false;
    }
  }

  static Future<void> shareOnWhatsApp(
      BuildContext context, String message) async {
    String url = "whatsapp://send?text=${Uri.encodeFull(message)}";
    await launchUrl(context, url);
  }

  static String formatDate(DateTime dateTime,
      {String format = 'dd MMM yy, h:m a'}) {
    return DateFormat(format).format(dateTime);
  }
}
