import 'package:flutter/material.dart';
import '/values/app_colors.dart';

class EarningCard extends StatelessWidget {
  const EarningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 130),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        itemCount: 3,
        itemBuilder: (context, index) {
          return _eachItem(context, index);
        },
      ),
    );
  }

  Widget _eachItem(BuildContext context, int index) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 36.0, horizontal: 36.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Rs. 3,500',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              "This Week",
              maxLines: 2,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.blueGrey),
            ),
          ],
        ),
      ),
    );
  }
}
