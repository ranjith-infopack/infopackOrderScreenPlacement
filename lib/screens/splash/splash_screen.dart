import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:workdone/widgets/loader.dart';
import 'package:provider/provider.dart';

import '../../values/app_colors.dart';
import 'splash_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() => SplashState();
}

class SplashState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider(
        create: (context) => SplashController(context),
        child: Consumer<SplashController>(builder: (context, model, child) {
          return SafeArea(
            child: Container(
              decoration: const BoxDecoration(color: AppColors.white),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 80.0),
                        Center(
                          child: Image.asset(
                            'assets/images/logo.png',
                            height: 60,
                          ),
                        ),
                        const SizedBox(height: 12.0),
                        Text(
                          'Powering your business efficiency',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge!
                              .copyWith(
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.primaryColor),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32.0),
                        const Loader(size: 24.0, color: AppColors.primaryColor),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text('Made with',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge!
                              .copyWith(
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.primaryColor,
                                  fontSize: 17)),
                      const SizedBox(width: 4.0),
                      const Icon(Icons.favorite,
                          color: AppColors.primaryColor, size: 17),
                      const SizedBox(width: 4.0),
                      Text('in Chennai!',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge!
                              .copyWith(
                                  fontWeight: FontWeight.w300,
                                  color: AppColors.primaryColor,
                                  fontSize: 17))
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
