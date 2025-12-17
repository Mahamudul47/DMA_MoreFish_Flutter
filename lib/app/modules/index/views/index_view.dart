import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:more_fish/app/common_widgets/common_alert_dialog.dart';
import 'package:more_fish/app/common_widgets/common_text.dart';
import '../../../routes/app_pages.dart';
import '../../home/views/home_view.dart';
import '../../more/views/more_view.dart';
import '../../notifications/views/notifications_view.dart';
import '../../profile/views/profile_view.dart';
import '../controllers/index_controller.dart';

class IndexView extends GetView<IndexController> {
  const IndexView({super.key});
  @override
  Widget build(BuildContext context) {

    final List<Widget> pages = [
      HomeView(),
      NotificationsView(),
      ProfileView(),
      MoreView(),
    ];

    return Obx((){
      return Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Color(0xffebffff),
          currentIndex: controller.selectedIndex.value,
          onTap: (index) {
            controller.selectedIndex.value = index;
            if(index ==1){
              if(controller.isLoggedIn.isEmpty){
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) => WillPopScope(
                    onWillPop: () async {
                      return false;
                    },
                    child: CommonAlertDialog(
                        notNow: () {
                          Get.back();
                          controller.selectedIndex.value = 0;
                        },
                        login: () => Get.toNamed(Routes.LOGIN),
                    ),
                  ),
                );
              }
            }
            if(index ==2){
              if(controller.isLoggedIn.isEmpty){
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) => WillPopScope(
                    onWillPop: () async {
                      return false;
                    },
                    child: CommonAlertDialog(
                      notNow: () {
                        Get.back();
                        controller.selectedIndex.value = 0;
                      },
                      login: () => Get.toNamed(Routes.LOGIN),
                    ),
                  ),
                );
              }
            }

          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xff0370c3),
          unselectedItemColor: Colors.blueGrey.shade300,
          elevation: 4,
          selectedLabelStyle: TextStyle(
            fontWeight: FontWeight.bold
          ),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'home'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: 'notifications'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'profile'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu),
              label: 'more'.tr,
            ),
          ],
        ),
      
      );
    });
  }
}
