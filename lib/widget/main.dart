import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:ionicons/ionicons.dart';

class MainFeedPage extends StatelessWidget {
  final String currentRoute;

  const MainFeedPage({super.key, this.currentRoute = 'home'});

  @override
  Widget build(BuildContext context) {
    final feed = [
      {'nama': 'Fasya', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Andi', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Andi', 'foto': 'assets/images/profile.jpg'},
    ];

    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              'Stories',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: feed.map((f) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.blue, width: 3),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              f['foto']!,
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(f['nama']!, style: const TextStyle(fontSize: 20)),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Feed',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            StaggeredGrid.count(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                StaggeredGridTile.count(
                  crossAxisCellCount: 2,
                  mainAxisCellCount: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              ClipOval(
                                child: Image.asset(
                                  'assets/images/profile.jpg',
                                  height: 40,
                                  width: 40,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 10),
                              Column(
                                children: [
                                  Text(
                                    'Blehkenzz1223',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '_blehkenzz3',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 15,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              SizedBox(
                                child: IconButton(onPressed: () {}, icon: Icon(Ionicons.notifications),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          SizedBox(
                            child: Container(
                              width: double.infinity,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Image.asset(
                                'assets/images/profile1.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Row(
                                children: [
                                  Icon(Ionicons.heart, color: Colors.pink,size: 30,),
                                  SizedBox(width: 10,),
                                  Icon(Ionicons.chatbubble, color: Colors.black,size: 30,),
                                  SizedBox(width: 10,),
                                  Icon(Ionicons.paperPlane, color: Colors.black,size: 30,),
                                  Spacer(),
                                  Icon(Ionicons.save, color: Colors.black,size: 30,),
                                ],
                              ),
                            )

                          )
                        ],
                      ),
                    ),
                  ),
                ),
                StaggeredGridTile.count(
                  crossAxisCellCount: 2,
                  mainAxisCellCount: 1,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.shade200,
                    ),
                    child: const Center(child: Text('wow')),
                  ),
                ),
                StaggeredGridTile.count(
                  crossAxisCellCount: 1,
                  mainAxisCellCount: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.shade200,
                    ),
                    child: const Center(child: Text('mamam')),
                  ),
                ),
                StaggeredGridTile.count(
                  crossAxisCellCount: 1,
                  mainAxisCellCount: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.shade200,
                    ),
                    child: const Center(child: Text('alamak')),
                  ),
                ),
                StaggeredGridTile.count(
                  crossAxisCellCount: 4,
                  mainAxisCellCount: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.shade200,
                    ),
                    child: const Center(child: Text('wkwkkww')),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
