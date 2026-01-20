import 'package:flutter/material.dart';
import 'package:workdone/models/subscription_model.dart';
import 'package:workdone/screens/webview/webview_controller.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../values/app_colors.dart';

class Webview extends StatefulWidget {
  final String url;
  final SubscriptionModel? subscriptionModel;
  final String? title;

  const Webview(
      {super.key, required this.url, this.subscriptionModel, this.title});

  @override
  State<Webview> createState() => _WebviewState();
}

class _WebviewState extends State<Webview> {
  Future<String> get _url async {
    await Future.delayed(const Duration(seconds: 1));
    return widget.url;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          WebviewController(widget.url, widget.subscriptionModel),
      child: Consumer<WebviewController>(builder: (context, model, child) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: FutureBuilder(
              future: _url,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return WebViewWidget(controller: model.webController);
                } else {
                  return const Center(
                    child: SizedBox(
                        height: 30,
                        width: 30,
                        child: CircularProgressIndicator(strokeWidth: 2)),
                  );
                }
              }),
        );
      }),
    );
  }
}
