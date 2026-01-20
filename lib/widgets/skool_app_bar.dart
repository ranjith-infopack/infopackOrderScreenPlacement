import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:workdone/controllers/connectivity_controller.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../controllers/user_controller.dart';
import '../core/router.dart';
import '../values/app_colors.dart';

class OffyAppBar extends StatelessWidget {
  final ConnectivityController controller;
  final bool? backEnabled;
  final bool? logoutEnabled;
  final String title;
  final String? description;

  const OffyAppBar(
      {super.key,
      required this.controller,
      this.backEnabled,
      this.logoutEnabled,
      required this.title,
      this.description});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.primaryColor,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      pinned: false,
      expandedHeight: 100.0,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsetsDirectional.only(start: 12, end: 12),
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: [
                  backEnabled == true
                      ? InkWell(
                          onTap: () => context.pop(),
                          child: Container(
                            alignment: Alignment.center,
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.white),
                            child: const Icon(
                              LucideIcons.arrowBigLeft,
                              size: 15,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        )
                      : Container(
                          alignment: Alignment.center,
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Colors.white),
                          child: const Icon(
                            LucideIcons.user,
                            size: 15,
                            color: AppColors.primaryColor,
                          ),
                        ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(color: Colors.white),
                      ),
                      if (description!.isNotEmpty)
                        Text(
                          description!,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: Colors.white),
                        ),
                    ],
                  ),
                ],
              ),
              logoutEnabled == true
                  ? InkWell(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text(
                                  'Are you sure you want to logout?'),
                              actions: [
                                TextButton(
                                  child: const Text('Cancel'),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                                TextButton(
                                  child: const Text('Logout'),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Provider.of<UserController>(context,
                                            listen: false)
                                        .user
                                        ?.delete();
                                    context.go('/login');
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: InkWell(
                        onTap: () {
                          // context.push('/settings');
                        },
                        child: const Icon(
                          LucideIcons.logOut,
                          size: 15,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : const SizedBox.shrink()
            ],
          ),
        ),
        centerTitle: false,
      ),
    );
  }
}
