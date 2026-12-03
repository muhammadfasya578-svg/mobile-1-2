import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mobile_1_2/widget/header.dart';
import 'package:mobile_1_2/widget/main.dart';
import 'package:mobile_1_2/widget/sidebar.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Row(
          children: [
            Expanded(flex: 1, child: Sidebar()),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Colors.grey.shade300,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(child: Header()),
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: MainFeedPage(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
