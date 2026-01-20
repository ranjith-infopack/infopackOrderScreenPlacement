import 'package:workdone/models/subscription_model.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../controllers/connectivity_controller.dart';
import '../../values/app_colors.dart';

class WebviewController extends ConnectivityController {
  SubscriptionModel? subscriptionModel;
  String url;

  late WebViewController webController;

  WebviewController(this.url, this.subscriptionModel) {
    // loadUser().then((value) {
    loadController();
    // });
  }

  Future<void> loadController() async {
    /*await cookieManager.setCookie(
      WebViewCookie(
        name: 'userData',
        value: json.encode(user!.toJson()),
        domain: apiEndpoint.apiBaseUrl,
        path: '/',
      ),
    );*/
    webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.backgroundColor)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            // if (request.url.endsWith(subscriptionModel!.callbackUrl)) {
            //   return NavigationDecision.prevent;
            // }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(url));
  }
}
