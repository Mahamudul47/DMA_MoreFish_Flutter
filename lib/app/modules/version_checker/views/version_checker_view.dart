import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:more_fish/app/res/colors/colors.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../common_widgets/common_container.dart';
import '../../../routes/app_pages.dart';
import '../controllers/version_checker_controller.dart';

class VersionCheckerView extends GetView<VersionCheckerController> {
  const VersionCheckerView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: CommonContainer(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonContainer(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                        "assets/icons/logo_trade_mark.jpg",
                      height: 150,
                      width: 150,
                    ),
                  ),
                ),
                SizedBox(height: 50,),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          Get.offAllNamed(Routes.INDEX);
                        },
                        child: CommonContainer(
                          height: 50,
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Not Now",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.justify,
                              ),

                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16,),
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                            final String pageId = "";
                            final messengerUrl = "https://play.google.com/store/apps/details?id=com.dmatechnologies.more_fish";
                            if (await canLaunchUrl(Uri.parse(messengerUrl))) {
                              await launchUrl(Uri.parse(messengerUrl), mode: LaunchMode.externalApplication);
                            } else {
                              throw 'Could not launch Messenger';
                            }
                        },
                        child: CommonContainer(
                          height: 50,
                          margin: EdgeInsets.symmetric(horizontal: 0, vertical: 16),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Update",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.justify,
                              ),

                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
