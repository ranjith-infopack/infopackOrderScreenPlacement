import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:workdone/core/router.dart';
import 'package:workdone/models/enquiry_model.dart';
import 'package:workdone/models/tag_model.dart';
import 'package:workdone/response_handlers/enquiries_response.dart';
import 'package:workdone/widgets/loader.dart';
import 'package:shimmer/shimmer.dart';
import '../../controllers/user_controller.dart';
import '/values/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/skool_app_bar.dart';
import 'home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeController homeController = HomeController();
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => homeController,
      child: Consumer<HomeController>(builder: (context, model, child) {
        return Scaffold(
          key: _key,
          backgroundColor: AppColors.primaryColor,
          body: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                    color: Colors.white,
                    height: MediaQuery.of(context).size.height * 0.80),
              ),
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
                  model.isLoading
                      ? SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            // child:
                            child: Container(
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30),
                                      topRight: Radius.circular(30))),
                              height: MediaQuery.of(context).size.height,
                              child: Image.network(
                                  "https://cdn.dribbble.com/userupload/11430367/file/original-e31eded194bef771a7780a64f5df6111.gif"),
                            ),
                          ),
                        )
                      : SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            // child:
                            child: Container(
                              decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30),
                                      topRight: Radius.circular(30))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 20),
                                  Column(
                                    children: loadDashboardChild(model),
                                  ),
                                  const SizedBox(height: 10),
                                ],
                              ),
                            ),
                          ),
                        ),
                  SliverList.builder(
                    itemBuilder: (BuildContext context, int index) {
                      EnquiryModel enquiry = model.enquires![index];
                      return Container(
                        color: Colors.white,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          child: InkWell(
                            child: getEnquireCard(enquiry),
                            onTap: () async {
                              await context.push('/enquiry',
                                  extra: {"enquiry": enquiry});
                              model.fetchSubscription();
                            },
                          ),
                        ),
                      );
                    },
                    itemCount: model.enquires?.length ?? 0,
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.12),
                  )
                ],
              )
            ],
          ),
        );
      }),
    );
  }

  Widget getEnquireCard(EnquiryModel enquiry) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(20.0)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(LucideIcons.clock,
                        size: Theme.of(context).textTheme.labelMedium?.fontSize,
                        color: AppColors.primaryColor),
                    const SizedBox(width: 5),
                    Text(
                      DateFormat('MMMM d, yyyy, h:mm a')
                          .format(enquiry.createdAt),
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w500),
                      softWrap: true,
                    )
                  ],
                ),
                loadStatusWidget(enquiry)
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.75,
                  child: Text(
                    enquiry.subject,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.w900),
                    softWrap: true,
                  ),
                ),
                /*Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(10.0)),
                )*/
              ],
            ),
            const SizedBox(height: 10),
            Text(
              enquiry.content,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.primaryColor, overflow: TextOverflow.clip),
              maxLines: 4,
            ),
            const SizedBox(height: 10),
            ((enquiry.tags?.length ?? 0) > 0)
                ? TagsWidget(tags: enquiry.tags)
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Widget buildShimmerContainer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 100, // Adjust height as needed
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
    );
  }

  Widget loadStatusWidget(EnquiryModel enquiry) {
    switch (enquiry.status) {
      case "OPEN":
        return Container(
          decoration: BoxDecoration(
              color: Colors.redAccent.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.0)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
            child: Text(
              'Open',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.redAccent, fontWeight: FontWeight.w500),
            ),
          ),
        );
      case "CLOSED":
        return Container(
          decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.0)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
            child: Text(
              'Closed',
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: Colors.green, fontWeight: FontWeight.w500),
            ),
          ),
        );
      case "IN_PROGRESS":
        return Container(
          decoration: BoxDecoration(
              color: Colors.deepOrange.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.0)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
            child: Text(
              'Ongoing',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.deepOrange, fontWeight: FontWeight.w500),
            ),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  List<Widget> loadDashboardChild(HomeController model) {
    List<Widget> children = [];

    children = [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          model.isLoading
              ? buildShimmerContainer()
              : Container(
                  height: MediaQuery.of(context).size.height * 0.15,
                  width: MediaQuery.of(context).size.width * 0.40,
                  decoration: BoxDecoration(
                      color: AppColors.whiteGreen,
                      borderRadius: BorderRadius.circular(20.0)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10.0, horizontal: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${model.dashboards?[DashboardCard.TODAY]!.icon}", // U
                          style: const TextStyle(
                            fontSize: 30, // Custom size for the emoji
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "${model.dashboards?[DashboardCard.TODAY]!.label}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w600),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
          model.isLoading
              ? buildShimmerContainer()
              : Container(
                  height: MediaQuery.of(context).size.height * 0.15,
                  width: MediaQuery.of(context).size.width * 0.50,
                  decoration: BoxDecoration(
                      color: AppColors.whiteBlue,
                      borderRadius: BorderRadius.circular(20.0)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10.0, horizontal: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${model.dashboards?[DashboardCard.OPEN]!.icon}",
                          // Unicode representation of the clock emoji
                          style: const TextStyle(
                            fontSize: 30, // Custom size for the emoji
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "${model.dashboards?[DashboardCard.OPEN]!.label}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w600),
                          ),
                        )
                      ],
                    ),
                  ),
                )
        ],
      ),
      const SizedBox(height: 10),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          model.isLoading
              ? buildShimmerContainer()
              : Container(
                  height: MediaQuery.of(context).size.height * 0.14,
                  width: MediaQuery.of(context).size.width * 0.52,
                  decoration: BoxDecoration(
                      color: AppColors.whiteRed,
                      borderRadius: BorderRadius.circular(20.0)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10.0, horizontal: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${model.dashboards?[DashboardCard.UNASSIGNED]!.icon}",
                          style: const TextStyle(
                            fontSize: 30, // Custom size for the emoji
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "${model.dashboards?[DashboardCard.UNASSIGNED]!.label}",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w700),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
          model.isLoading
              ? buildShimmerContainer()
              : Container(
                  height: MediaQuery.of(context).size.height * 0.14,
                  width: MediaQuery.of(context).size.width * 0.38,
                  decoration: BoxDecoration(
                      color: AppColors.whiteSandal,
                      borderRadius: BorderRadius.circular(20.0)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10.0, horizontal: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${model.dashboards?[DashboardCard.CLOSED]!.icon}",
                          style: const TextStyle(
                            fontSize: 30, // Custom size for the emoji
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "${model.dashboards?[DashboardCard.CLOSED]!.label}",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w700),
                          ),
                        )
                      ],
                    ),
                  ),
                )
        ],
      ),
      const SizedBox(height: 10),
    ];

    return children;
  }
}

class TagsWidget extends StatelessWidget {
  final List<TagModel>? tags;

  const TagsWidget({super.key, required this.tags});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 2, // Horizontal spacing between chips
      runSpacing: -8, // Vertical spacing between rows of chips
      children: tags!.map((tag) {
        return Chip(
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          label: Text(tag.tag),
          backgroundColor: AppColors.whiteSandal,
          labelStyle:
              const TextStyle(color: AppColors.primaryColor, fontSize: 12),
          // You can add more styling properties to customize the chips
        );
      }).toList(),
    );
  }
}
