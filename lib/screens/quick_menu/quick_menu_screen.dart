import 'package:flutter/material.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:intl/intl.dart';
import 'package:workdone/widgets/loader.dart';
import 'package:provider/provider.dart';
import 'package:workdone/screens/quick_menu/quick_menu_controller.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../controllers/user_controller.dart';
import '../../values/app_colors.dart';
import '../../widgets/skool_app_bar.dart';

class QuickMenuScreen extends StatefulWidget {
  const QuickMenuScreen({super.key});

  @override
  State<QuickMenuScreen> createState() => _QuickMenuScreenState();
}

class _QuickMenuScreenState extends State<QuickMenuScreen> {
  QuickMenuController homeController = QuickMenuController();
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => homeController,
      child: Consumer<QuickMenuController>(builder: (context, model, child) {
        return Scaffold(
          key: _key,
          backgroundColor: AppColors.primaryColor,
          body: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  OffyAppBar(
                      controller: model,
                      backEnabled: false,
                      logoutEnabled: true,
                      title:
                          '${Provider.of<UserController>(context, listen: false).user?.name!}',
                      description:
                          '${Provider.of<UserController>(context, listen: false).user?.companyName!}'),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Container(
                        height: MediaQuery.of(context).size.height,
                        decoration: const BoxDecoration(
                            color: AppColors.backgroundColor,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: loadChildren(model),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              model.isLoading
                  ? Container(
                      color: Colors.white.withOpacity(0.5),
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: const Center(
                          child:
                              Loader(color: AppColors.primaryColor, size: 50)),
                    )
                  : const SizedBox.shrink()
            ],
          ),
        );
      }),
    );
  }

  List<Widget> loadChildren(QuickMenuController model) {
    List<Widget> children = [];

    if (model.subscriptions?.isNotEmpty ?? false) {
      children.add(const SizedBox(height: 20));

      children.add(Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Text(
          'Import options',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.primaryColor, fontWeight: FontWeight.w500),
        ),
      ));
    }

    model.subscriptions?.forEach((element) {
      children.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
        child: InkWell(
          onTap: () async {
            print(element.credentials);
            final googleClientId = element.credentials['client_id'];
            final callbackUrlScheme =
                element.credentials['callback_uri_scheme'];

            // Construct the url
            final authUrl =
                Uri.https('accounts.google.com', '/o/oauth2/v2/auth', {
              'response_type': 'code',
              'client_id': googleClientId,
              'redirect_uri': '$callbackUrlScheme:/',
              'scope': [
                'email',
                'profile',
                'https://mail.google.com/',
                'https://www.googleapis.com/auth/userinfo.email',
                'https://www.googleapis.com/auth/userinfo.profile'
              ].join(' '),
              'access_type': 'offline',
              'prompt': 'consent',
            });

            // Present the dialog to the user
            final result = await FlutterWebAuth2.authenticate(
              url: authUrl.toString(),
              callbackUrlScheme: callbackUrlScheme,
            );

            print("result :: $result");

            final code = Uri.parse(result).queryParameters['code'];
            if (code == null) throw Exception('No code returned');

            Map<String, String> data = {
              'client_id': googleClientId,
              'redirect_uri': '$callbackUrlScheme:/',
              'grant_type': 'authorization_code',
              'code': code,
            };

            await model.agentCrentials(data, element.subscriptionId);
          },
          child: Container(
            padding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30), color: Colors.white),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(element.logoUrl),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      element.name,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      element.description,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                SizedBox(width: MediaQuery.of(context).size.width * 0.30)
              ],
            ),
          ),
        ),
      ));
    });

    if (model.agents?.isNotEmpty ?? false) {
      children.add(const SizedBox(height: 20));

      children.add(Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Text(
          'Already configured agents',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.primaryColor, fontWeight: FontWeight.w500),
        ),
      ));
    }

    model.agents?.forEach((element) {
      children.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
        child: InkWell(
          onTap: () async {
            var result = await model.syncAgent(element);
            if (result is String) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(result),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }

              model.fetchSubscription();
            }
          },
          child: Container(
            padding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30), color: Colors.white),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        image: DecorationImage(
                          image: NetworkImage(element.imageUrl),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          element.name,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold),
                        ),
                        Text(
                          element.email,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold),
                        ),
                        Text(
                          DateFormat('MMMM d, yyyy, h:mm a')
                              .format(element.lastSyncDate),
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.primaryColor),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 20),
                      child: Text(
                        "Sync",
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ));
    });

    return children;
  }
}
