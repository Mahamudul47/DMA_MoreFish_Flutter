import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import '../../../common_widgets/common_container.dart';
import '../../../routes/app_pages.dart';
import '../../index/views/index_view.dart';
import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    controller.versionCheck();
    Future.delayed(Duration(seconds: 2), (){
      print(controller.versionCheckerResponse.value?.results?[0].versionNumber);
      if(controller.versionCheckerResponse.value?.results?[0].versionNumber != "2.1.2"){
        Get.offAllNamed(Routes.VERSION_CHECKER);
      }
      else{
        Get.offAllNamed(Routes.INDEX);
      }
    });


    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Color(0xffebffff),
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.dark,
      ),
    );



    return Scaffold(
      body: CommonContainer(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CommonContainer(
                child: ClipRRect(
                  child: Image.asset(
                    "assets/icons/logo_trade_mark.jpg",
                    height: 100,
                    width: 100,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              SizedBox(height: 14,),
              Text(
                'Intelligent Solutions For Acquaculture',
                style: TextStyle(
                    fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
