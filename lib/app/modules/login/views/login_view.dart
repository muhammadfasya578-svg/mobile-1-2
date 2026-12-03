import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:ionicons/ionicons.dart';
import 'package:mobile_1_2/app/routes/app_pages.dart';

import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],

      body:
      Container(
        margin: context.isPhone
            ? EdgeInsets.all(30)
            : EdgeInsets.all(Get.height * 0.1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Colors.white,
        ),
        child: Row(
          children: [
            // biru
            !context.isPhone
                ? Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(50),
                          bottomLeft: Radius.circular(50),
                        ),
                        color: Colors.blue,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Welcome',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 70,
                              ),
                            ),
                            Text(
                              'Please Sign in',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                              ),
                            ),
                            Text(
                              'Start Journey With Us',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                : const SizedBox(),
            // putih
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: context.isPhone
                      ? BorderRadius.circular(50)
                      : const BorderRadius.only(
                          topRight: Radius.circular(50),
                          bottomRight: Radius.circular(50),
                        ),
                  color: Colors.white,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    context.isPhone
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome',
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 60,
                                ),
                              ),
                              SizedBox(height: 20),
                              Text(
                                'Please Sign in',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 25,
                                ),
                              ),
                              Text(
                                'Start Journey With Us',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          )
                        : SizedBox(),

                    SizedBox(height: 20),
                    Image.asset(
                      'assets/images/login.jpg',
                      height: context.isPhone
                          ? Get.height * 0.34
                          : Get.height * 0.5,
                    ),
                    SizedBox(height: 80),

                    FloatingActionButton.extended(
                      onPressed: () => Get.toNamed(Routes.HOME),
                      backgroundColor: Colors.blueAccent,
                      label: Text(
                        'Sign in With Google Us',
                        style: TextStyle(color: Colors.white),
                      ),
                      icon: Icon(Ionicons.logoGoogle, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
