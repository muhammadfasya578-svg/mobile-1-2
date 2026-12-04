import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:mobile_1_2/app/routes/app_pages.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final String currentRoute;

  const Sidebar({super.key, this.currentRoute = 'home'});

  Widget _menuItem({
    required String route,
    required String title,
    required IconData activeIcon,
    required IconData inactiveIcon,
    required VoidCallback onTap,
  }) {
    final bool isActive = currentRoute == route;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 66,
              height: 32,
              decoration: BoxDecoration(
                color: isActive ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                isActive ? activeIcon : inactiveIcon,
                color: Colors.grey.shade700,
                size: 28,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              title,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 17,fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stories = [
      {'nama': 'Fasya', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Andi', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 20, bottom: 30),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                FlutterLogo(size: 35),
                SizedBox(width: 10),
                Text(
                  'Flutter',
                  style: TextStyle(fontSize: 35, color: Colors.grey,fontWeight: FontWeight.bold),
                ),
                Text(
                  '.Dev',
                  style: TextStyle(fontSize: 35, color: Colors.blue),
                ),
              ],
            ),
          ),

          // Profil
          ClipOval(
            child: Image.asset(
              'assets/images/profile1.jpg',
              height: 150,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Muhammad Fasya',
            style: TextStyle(fontSize: 20, color: Colors.black,fontWeight: FontWeight.bold),
          ),
          const Text(
            '@fasya',
            style: TextStyle(color: Colors.grey, fontSize: 15,fontStyle: FontStyle.italic),
          ),

          // Statistik
          Padding(
            padding: const EdgeInsets.all(20),
            child: IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children:  [
                  Column(children: [Text('Suka'), Text('100')]),
                  VerticalDivider(width: 10, thickness: 2, color: Colors.grey),
                  Column(children: [Text('Followers'), Text('200')]),
                  VerticalDivider(width: 10, thickness: 2, color: Colors.grey),
                  Column(children: [Text('Following'), Text('300')]),
                ],
              ),
            ),
          ),

          // Keahlian
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 35),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Keahlian Saya',
                    style: TextStyle(fontSize: 22, color: Colors.black,fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'UI Designer | Flutter | Devops',
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),

                ],
              ),
            ),
          ),
          const SizedBox(height: 25),

          // Story
          SizedBox(
            width: double.infinity,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: InkWell(
                      onTap: () {},
                      child: Column(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade200,
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: Icon(
                              Ionicons.add,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text('Tambah'),
                        ],
                      ),
                    ),
                  ),
                  ...stories.map((s) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.blue, width: 2),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                s['foto']!,
                                height: 40,
                                width: 40,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(s['nama']!,style: TextStyle(fontSize: 15),),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),

          // Menu
          _menuItem(
            route: 'home',
            title: 'Home',
            activeIcon: Icons.home,
            inactiveIcon: Icons.desktop_windows_outlined,
            onTap: () => Get.toNamed(Routes.HOME),
          ),
          _menuItem(
            route: 'dashboard',
            title: 'Dashboard',
            activeIcon: Icons.dashboard,
            inactiveIcon: Icons.dashboard_outlined,
            onTap: () => Get.toNamed(Routes.DASHBOARD),
          ),
          _menuItem(
            route: 'task',
            title: 'Task',
            activeIcon: Icons.view_in_ar,
            inactiveIcon: Icons.view_in_ar_outlined,
            onTap: () {},
          ),
          _menuItem(
            route: 'friends',
            title: 'Friends',
            activeIcon: Icons.favorite,
            inactiveIcon: Icons.favorite_border,
            onTap: () {},
          ),
          _menuItem(
            route: 'profile',
            title: 'Profile',
            activeIcon: Icons.person,
            inactiveIcon: Icons.person_outline,
            onTap: () {},
          ),
          const SizedBox(height: 35),

          // Logout
          InkWell(
            onTap: () => Get.offAllNamed(Routes.LOGIN),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                children: [
                  Icon(Ionicons.logOut, color: Colors.grey.shade800, size: 30),
                  const SizedBox(width: 15),
                  Text(
                    'Logout',
                    style: TextStyle(color: Colors.grey.shade800, fontSize: 20,fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
