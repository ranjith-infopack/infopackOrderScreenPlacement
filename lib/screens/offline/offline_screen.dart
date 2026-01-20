import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SvgPicture.asset(
              'assets/images/no_internet.svg',
              height: 100,
            ),
            const SizedBox(height: 36.0),
            const Text('No Internet!'),
            const SizedBox(height: 36.0),
            Container(
              padding: const EdgeInsets.only(right: 20.0, left: 24.0),
              child: const Text(
                'You seem to be offline. Please check your internet connection and restart the app.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
