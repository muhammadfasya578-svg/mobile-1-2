import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_1_2/widget/header.dart';
import 'package:mobile_1_2/widget/navbar_mobile.dart';
import 'package:mobile_1_2/widget/sidebar.dart';

class Main extends StatelessWidget {
  final Widget child;
  final String currentRoute;

  const Main ({super.key, required this.child, this.currentRoute = 'home'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Row(
          children: [
            !context.isPhone ?
            Expanded(flex: 1, child: Sidebar(currentRoute: currentRoute,)): SizedBox(),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(!context.isPhone? 50 : 0),
                    color: !context.isPhone? Colors.grey.shade300 : Colors.white,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(child: Header()),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: child,
                        ),
                      ),
                      context.isPhone ?
                      const NavbarMobile():SizedBox(),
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