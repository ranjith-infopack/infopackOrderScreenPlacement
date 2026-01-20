import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:workdone/models/enquiry_model.dart';
import 'package:workdone/screens/enquiry_detail/enquiry_detail_controller.dart';
import 'package:provider/provider.dart';

import '../../values/app_colors.dart';
import '../../widgets/skool_app_bar.dart';
import '../home/home_screen.dart';

class EnquiryDetailScreen extends StatefulWidget {
  final EnquiryModel enquiry;

  const EnquiryDetailScreen(this.enquiry, {super.key});

  @override
  State<EnquiryDetailScreen> createState() => _EnquiryDetailScreenState();
}

class _EnquiryDetailScreenState extends State<EnquiryDetailScreen> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => EnquiryDetailController(widget.enquiry),
      child:
          Consumer<EnquiryDetailController>(builder: (context, model, child) {
        return Scaffold(
          key: _key,
          backgroundColor: AppColors.primaryColor,
          body: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                    color: AppColors.backgroundColor,
                    height: MediaQuery.of(context).size.height * 0.80),
              ),
              CustomScrollView(
                slivers: [
                  OffyAppBar(
                      controller: model,
                      backEnabled: true,
                      logoutEnabled: false,
                      title: 'Enquired on',
                      description: DateFormat('MMMM d, yyyy, h:mm a')
                          .format(widget.enquiry.createdAt)),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Container(
                        decoration: const BoxDecoration(
                            color: AppColors.backgroundColor,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30))),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              Text(
                                "Subject",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w900),
                                softWrap: true,
                              ),
                              Text(
                                widget.enquiry.subject,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w500),
                                softWrap: true,
                              ),
                              Text(
                                "Content",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w900),
                                softWrap: true,
                              ),
                              Text(
                                widget.enquiry.content,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w500),
                                softWrap: true,
                              ),
                              Text(
                                "Status",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w900),
                                softWrap: true,
                              ),
                              const SizedBox(height: 10),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: loadStatusOptions(model),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Priority",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w900),
                                softWrap: true,
                              ),
                              const SizedBox(height: 10),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: loadPriorityOptions(model),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Tags",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                        color: AppColors.primaryColor,
                                        fontWeight: FontWeight.w900),
                                softWrap: true,
                              ),
                              const SizedBox(height: 10),
                              ((model.enquiry.tags?.length ?? 0) > 0)
                                  ? TagsWidget(tags: model.enquiry.tags)
                                  : const SizedBox.shrink(),
                              const SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.77,
                                    child: TextField(
                                      controller: model.tagsController,
                                      keyboardType: TextInputType.text,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          color: AppColors.primaryColor),
                                      decoration: const InputDecoration(
                                        hintText: 'Tags: Lead, Enquire',
                                        hintStyle: TextStyle(
                                            fontSize: 16,
                                            color: AppColors.primaryColor),
                                        enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: AppColors.primaryColor),
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(30))),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: AppColors.primaryColor),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(30)),
                                        ),
                                        border: OutlineInputBorder(),
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 24.0, vertical: 18.0),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      if (model
                                          .tagsController.text.isNotEmpty) {
                                        var exist = false;
                                        model.enquiry.tags?.forEach((element) {
                                          if (model.tagsController.text ==
                                              element.tag) {
                                            exist = true;
                                          }
                                        });

                                        if (exist == false) {
                                          model.addTags(
                                              model.tagsController.text);
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content:
                                                  Text('Tag already exist'),
                                              duration: Duration(seconds: 2),
                                            ),
                                          );
                                        }
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text('Tag is empty'),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      }
                                    },
                                    child: Container(
                                      width: 60,
                                      height: 60,
                                      decoration: BoxDecoration(
                                          color: AppColors.primaryColor,
                                          borderRadius:
                                              BorderRadius.circular(60)),
                                      child: const Center(
                                          child: Icon(LucideIcons.check,
                                              size: 30, color: Colors.white)),
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(height: 80),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              model.saveChanges
                  ? Positioned(
                      bottom: 0,
                      child: InkWell(
                        onTap: () async {
                          var result = await model.updateEnquire();
                          if (result is String) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(result),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          }
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 70,
                          color: AppColors.primaryColor,
                          child: Center(
                            child: Text(
                              "Save Changes",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ))
                  : const SizedBox.shrink()
            ],
          ),
        );
      }),
    );
  }

  List<Widget> loadStatusOptions(EnquiryDetailController model) {
    List<Widget> children = [];

    for (var status in EnquiryStatus.values) {
      switch (status) {
        case EnquiryStatus.OPEN:
          children.add(InkWell(
            onTap: () {
              model.changeStatus(EnquiryStatus.OPEN.name);
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.30,
              height: 50,
              decoration: BoxDecoration(
                  color: Colors.redAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50.0)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      model.enquiry.status == "OPEN"
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: const Center(
                                      child: Icon(LucideIcons.check,
                                          size: 10, color: Colors.redAccent)),
                                ),
                                const SizedBox(width: 10)
                              ],
                            )
                          : const SizedBox.shrink(),
                      Text(
                        "Open",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
          children.add(const SizedBox(width: 10));
          // Perform actions for open status
          break;
        case EnquiryStatus.IN_PROGRESS:
          children.add(InkWell(
            onTap: () {
              model.changeStatus(EnquiryStatus.IN_PROGRESS.name);
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.32,
              height: 50,
              decoration: BoxDecoration(
                  color: Colors.deepOrangeAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50.0)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      model.enquiry.status == "IN_PROGRESS"
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: const Center(
                                      child: Icon(LucideIcons.check,
                                          size: 10,
                                          color: Colors.deepOrangeAccent)),
                                ),
                                const SizedBox(width: 10)
                              ],
                            )
                          : const SizedBox.shrink(),
                      Text(
                        "Ongoing",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.deepOrangeAccent,
                            fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
          children.add(const SizedBox(width: 10));
          // Perform actions for inProgress status
          break;
        case EnquiryStatus.CLOSED:
          children.add(InkWell(
            onTap: () {
              model.changeStatus(EnquiryStatus.CLOSED.name);
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.30,
              height: 50,
              decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50.0)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      model.enquiry.status == "CLOSED"
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: const Center(
                                      child: Icon(LucideIcons.check,
                                          size: 10, color: Colors.green)),
                                ),
                                const SizedBox(width: 10)
                              ],
                            )
                          : const SizedBox.shrink(),
                      Text(
                        "Closed",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.green, fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
          // Perform actions for closed status
          break;
      }
    }
    return children;
  }

  List<Widget> loadPriorityOptions(EnquiryDetailController model) {
    List<Widget> children = [];

    for (var status in EnquiryPriority.values) {
      switch (status) {
        case EnquiryPriority.LOW:
          children.add(InkWell(
            onTap: () {
              model.changePriority(EnquiryPriority.LOW.name);
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.30,
              height: 50,
              decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50.0)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      model.enquiry.priority == "LOW"
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: const Center(
                                      child: Icon(LucideIcons.check,
                                          size: 10, color: Colors.blueAccent)),
                                ),
                                const SizedBox(width: 10)
                              ],
                            )
                          : const SizedBox.shrink(),
                      Text(
                        "Low",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
          children.add(const SizedBox(width: 10));
          // Perform actions for open status
          break;
        case EnquiryPriority.MEDIUM:
          children.add(InkWell(
            onTap: () {
              model.changePriority(EnquiryPriority.MEDIUM.name);
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.30,
              height: 50,
              decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50.0)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      model.enquiry.priority == "MEDIUM"
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: const Center(
                                      child: Icon(LucideIcons.check,
                                          size: 10, color: Colors.orange)),
                                ),
                                const SizedBox(width: 10)
                              ],
                            )
                          : const SizedBox.shrink(),
                      Text(
                        "Medium",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.orange, fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
          children.add(const SizedBox(width: 10));
          // Perform actions for inProgress status
          break;
        case EnquiryPriority.HIGH:
          children.add(InkWell(
            onTap: () {
              model.changePriority(EnquiryPriority.HIGH.name);
            },
            child: Container(
              width: MediaQuery.of(context).size.width * 0.30,
              height: 50,
              decoration: BoxDecoration(
                  color: Colors.redAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(50.0)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 3),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      model.enquiry.priority == "HIGH"
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: const Center(
                                      child: Icon(LucideIcons.check,
                                          size: 10, color: Colors.redAccent)),
                                ),
                                const SizedBox(width: 10)
                              ],
                            )
                          : const SizedBox.shrink(),
                      Text(
                        "High",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.w700),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ));
          // Perform actions for closed status
          break;
      }
    }
    return children;
  }
}
