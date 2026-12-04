import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:mobile_1_2/app/routes/app_pages.dart';

class NavbarMobile extends StatelessWidget {
  final String currentRoute;

  const NavbarMobile({super.key, this.currentRoute = 'home'});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(onPressed: () => Get.toNamed(Routes.HOME), icon: Icon(Icons.home,size: 40,)),
          IconButton(onPressed: () => Get.toNamed(Routes.DASHBOARD), icon: Icon(Icons.dashboard,size: 40,)),
          IconButton(onPressed: () {}, icon: Icon(Icons.add,size: 40,)),
          IconButton(onPressed: () {}, icon: Icon(Ionicons.heart,size: 40,)),
          IconButton(onPressed: () {}, icon: Icon(Icons.live_tv,size: 40,)),
        ],
      ),
    );
  }
}
