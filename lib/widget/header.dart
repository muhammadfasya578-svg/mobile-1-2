import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:mobile_1_2/app/routes/app_pages.dart';

class Header extends StatelessWidget {
  final String currentRoute;

  const Header({super.key, this.currentRoute = 'home'});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child:
      !context.isPhone?
      Row(
        children: [
          Expanded(
            flex: 2,
            child:
            TextField(
              onChanged: (v) => print(v),
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.grey.shade600),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.blue, width: 2),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            )
          ),
          Expanded(
              flex: 1,
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      flex: 1,
                      child:
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () => Get.offAllNamed(Routes.HOME),
                            child: const Icon(
                              Ionicons.notifications,
                              color: Colors.black,
                              size: 35,
                            ),
                          ),
                          const SizedBox(width: 20),
                          InkWell(
                            onTap: () {
                            },
                            child: const Icon(
                              Ionicons.chatbubbleOutline,
                              color: Colors.black,
                              size: 35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 20,),
                    SizedBox(
                      width: 190,
                      height: 45,
                      child: FloatingActionButton.extended(
                        onPressed: (){},
                        backgroundColor: Colors.blue,
                        label: Text(
                          'Create a Post',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                        icon: Icon(Ionicons.add,color: Colors.white,size: 17,),
                      ),
                    ),
                  ],
                ),
              )
          ),
        ],
      ):
      Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt, color: Colors.black, size: 35),
          ),
          const Spacer(),
          const Text(
            'Flutter',
            style: TextStyle(fontSize: 22, color: Colors.grey, fontWeight: FontWeight.bold),
          ),
          const Text(
            '.Dev',
            style: TextStyle(fontSize: 22, color: Colors.blue, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.live_tv, color: Colors.black, size: 35),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Ionicons.paperPlane, color: Colors.black, size: 35),
          ),
        ],
      ),
    );
  }
}
