import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import 'package:mobile_1_2/app/modules/home/controllers/home_controller.dart';
import 'package:mobile_1_2/widget/main.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = [
      {'nama': 'Fasya', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Rizki', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Andi', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Budi', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Dina', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Sony', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Maya', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Raka', 'foto': 'assets/images/profile1.jpg'},
      {'nama': 'Lia', 'foto': 'assets/images/profile.jpg'},
      {'nama': 'Andi', 'foto': 'assets/images/profile.jpg'},
    ];

    final feeds = [
      {
        'nama': 'Blehkenzz',
        'username': '_blehkenzz3',
        'foto': 'assets/images/profile1.jpg',
        'posting_image': 'assets/images/profile1.jpg',
        'caption': 'Golden hour di pinggir kota selalu jadi waktu favoritku buat hunting foto. Cahayanya hangat, bayangannya panjang, dan suasananya tenang banget. Hari ini aku bawa kamera lama, hasilnya di luar dugaan, grain-nya dapet banget. Besok mau coba lokasi lain yang lebih tinggi.',
        'judul': 'Golden Hour',
      },
      {
        'nama': 'Rizki Ramadhan',
        'username': '_rizkiii',
        'foto': 'assets/images/profile.jpg',
        'posting_image': 'assets/images/login.jpg',
        'caption': 'Kopi pagi dan kode yang belum selesai, kombinasi paling sempurna buat memulai hari. Semalam begadang benerin bug yang ternyata cuma salah satu tanda kurung. Pelajaran hari ini: jangan ngoding pas ngantuk. Tapi tetap seru, apalagi pas akhirnya semua jalan.',
        'judul': 'Ngoding Pagi',
      },
      {
        'nama': 'Andi Pratama',
        'username': '_andipr',
        'foto': 'assets/images/profile1.jpg',
        'posting_image': 'assets/images/profile.jpg',
        'caption': 'Weekend kemarin akhirnya naik gunung bareng anak-anak komunitas. Jalurnya lumayan nanjak, napas sampai habis, tapi pemandangan di puncak bikin semua capek hilang. Turun malah lebih berat karena lutut udah protes. Next trip harus latihan lari dulu.',
        'judul': 'Pendakian',
      },
      {
        'nama': 'Budi Santoso',
        'username': '_budi.s',
        'foto': 'assets/images/profile.jpg',
        'posting_image': 'assets/images/profile1.jpg',
        'caption': 'Lagi belajar Flutter dari nol dan ternyata konsep widget itu seru banget. Semua hal ternyata widget, bahkan padding pun widget. Awalnya bingung sama Row dan Column, sekarang mulai kebayang. Targetnya minggu ini bisa bikin satu aplikasi lengkap.',
        'judul': 'Belajar Flutter',
      },
      {
        'nama': 'Dina Aulia',
        'username': '_dinaaulia',
        'foto': 'assets/images/profile1.jpg',
        'posting_image': 'assets/images/login.jpg',
        'caption': 'Sunset hari ini cantik banget, langitnya campuran oranye, ungu, dan pink. Sengaja berhenti di pinggir jalan cuma buat ambil beberapa foto. Kadang hal sederhana kayak gini yang bikin hari terasa lebih baik. Semoga besok langitnya secantik ini lagi.',
        'judul': 'Sunset',
      },
      {
        'nama': 'Fasya',
        'username': '_fasya',
        'foto': 'assets/images/profile.jpg',
        'posting_image': 'assets/images/profile.jpg',
        'caption': 'Setup meja baru akhirnya selesai juga setelah berminggu-minggu ditunda. Monitor dinaikin, kabel dirapikan, lampu belajar diganti yang lebih hangat. Rasanya jadi makin semangat buat bikin project. Sekarang tinggal tantangan terbesar: jangan berantakan lagi.',
        'judul': 'Desk Setup',
      },
    ];

    return Main(
      child: SingleChildScrollView(
        padding: !context.isPhone ? EdgeInsets.symmetric(horizontal: 20, vertical: 16) : EdgeInsets.symmetric(horizontal: 1, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Stories',
              style: TextStyle(fontSize: !context.isPhone? 40 : 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // story
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: stories.map((s) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.blue, width: 3),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                            ClipOval(
                            child: Image.asset(
                              s['foto']!,
                              height: context.isPhone ? 90 : 120,
                              width: context.isPhone ? 90 : 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: -1,
                            right: -2,
                            child: Container(
                              padding: const EdgeInsets.all(3), // ring luar (warna bg)
                              decoration: const BoxDecoration(
                                color: Colors.grey,
                                shape: BoxShape.circle,
                              ),
                              child: Container(
                                padding: const EdgeInsets.all(1),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child:
                                IconButton(onPressed: () {}, icon: Icon(Ionicons.add, size: 20, color: Colors.black,))

                              ),
                            ),
                          )
                            ],
                        ),
                        // const SizedBox(height: 10),
                        // Text(s['nama']!, style: const TextStyle(fontSize: 20)),
                        )
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),

            Text(
              'Feed',
              style: TextStyle(fontSize: !context.isPhone? 40 : 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // ===== Feed grid =====


            StaggeredGrid.count(
              crossAxisCount: context.isPhone? 1 : 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: feeds.map((f) {
                return StaggeredGridTile.fit(
                  crossAxisCellCount: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header kartu
                          Row(
                            children: [
                              ClipOval(
                                child: Image.asset(
                                  f['foto']!,
                                  height: 40,
                                  width: 40,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    f['nama']!,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    f['username']!,
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 15,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.more_horiz),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Gambar postingan
                          Container(
                            width: double.infinity,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Image.asset(
                              f['posting_image']!,
                              height: 250,
                              fit: BoxFit.cover,
                            ),
                          ),

                          // Aksi
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Ionicons.heart),
                                  color: Colors.pink,
                                ),
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Ionicons.chatbubble),
                                  color: Colors.black,
                                ),
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Ionicons.paperPlane),
                                  color: Colors.black,
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Ionicons.bookmark),
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          ),

                          // Liked by + caption
                          Row(
                            children: [
                              ClipOval(
                                child: Image.asset(
                                  f['foto']!,
                                  height: 23,
                                  width: 23,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 7),
                              const Text(
                                'Liked By',
                                style: TextStyle(fontSize: 13),
                              ),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  f['judul']!,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 7),
                          Text(
                            f['caption']!,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
