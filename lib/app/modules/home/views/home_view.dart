import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  // 🌿 Warna utama
  static const Color primary = Color(0xFF7FB77E);
  static const Color light = Color(0xFFF1F8F4);
  static const Color dark = Color(0xFF2D5A4F);
  static const Color accent = Color(0xFFA7D7C5);

  // ================= AUTO COLOR =================
  Color getColorFromString(String text) {
    final colors = [
      const Color(0xFF6C63FF),
      const Color(0xFF00BFA6),
      const Color(0xFFFF8A65),
      const Color(0xFF42A5F5),
      const Color(0xFF66BB6A),
      const Color(0xFFFFC107),
      const Color(0xFFEC407A),
    ];

    int index = text.hashCode.abs() % colors.length;
    return colors[index];
  }

  // ================= AUTO ICON =================
  IconData getIconFromClass(String text) {
    final t = text.toLowerCase();

    if (t.contains('matematika') || t.contains('math')) {
      return Icons.calculate_rounded;
    } else if (t.contains('bahasa') ||
        t.contains('indonesia') ||
        t.contains('inggris')) {
      return Icons.menu_book_rounded;
    } else if (t.contains('kimia')) {
      return Icons.biotech_rounded;
    } else if (t.contains('fisika')) {
      return Icons.science_rounded;
    } else if (t.contains('komputer') || t.contains('ti')) {
      return Icons.computer_rounded;
    } else {
      return Icons.school_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: light,

      // ================= APPBAR =================
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(85),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [primary, primary.withOpacity(0.8), accent],
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.class_rounded,
                      color: Colors.white, size: 26),
                  const SizedBox(width: 8),
                  const Text(
                    "Daftar Kelas",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),

                  const Spacer(),

                  // 🔔 NOTIF
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_none,
                            color: Colors.white),
                      ),
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(width: 8),

                  // 👤 USER
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "Mahasiswa",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Universitas Bengkulu",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      const CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.white,
                        child:
                            Icon(Icons.person, color: primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // ================= FAB =================
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: dark,
        onPressed: () => Get.toNamed(Routes.TAMBAH_KELAS),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Tambah Kelas",
        style: TextStyle(
        color: Colors.white, 
        fontWeight: FontWeight.bold,
    ),
  ),
),
      // ================= BODY =================
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 16),

              // ================= LOTTIE CARD =================
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Lottie.asset(
                      'assets/lottie/home.json',
                      height: 170,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Selamat Datang 👋",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: dark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Kelola kelasmu dengan mudah",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ================= HEADER =================
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.grid_view_rounded,
                        color: primary),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Kelas Kamu",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: dark,
                          ),
                        ),
                        Text(
                          "Daftar semua kelas yang kamu ikuti",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // ================= LIST =================
              if (controller.semuaKelas.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(30),
                  child: Text("Belum ada data kelas"),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(),
                  itemCount:
                      controller.semuaKelas.length,
                  itemBuilder: (context, index) {
                    final d =
                        controller.semuaKelas[index];
                    final color = getColorFromString(
                        d['nama_kelas'] ?? '');
                    final icon = getIconFromClass(
                        d['nama_kelas'] ?? '');

                    return GestureDetector(
                      onTap: () => Get.toNamed(
                        Routes.DETAIL_KELAS,
                        arguments: d,
                      ),
                      child: Container(
                        margin:
                            const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8),
                        padding:
                            const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  color.withOpacity(0.2),
                              blurRadius: 10,
                              offset:
                                  const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    color,
                                    color.withOpacity(0.6)
                                  ],
                                ),
                                borderRadius:
                                    BorderRadius.circular(
                                        14),
                              ),
                              child: Icon(icon,
                                  color: Colors.white),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                children: [
                                  Text(
                                    d['nama_kelas'] ??
                                        '-',
                                    style: TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                      fontSize: 15,
                                      color: color,
                                    ),
                                  ),
                                  const SizedBox(
                                      height: 6),
                                  Text(
                                    "${d['ruangan'] ?? '-'} • ${d['jam'] ?? '-'}",
                                    style:
                                        const TextStyle(
                                      fontSize: 12,
                                      color:
                                          Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Icon(
                                    Icons
                                        .person_outline,
                                    size: 18,
                                    color: color),
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    d['pengampu'] ??
                                        '-',
                                    overflow:
                                        TextOverflow
                                            .ellipsis,
                                    textAlign:
                                        TextAlign.center,
                                    style:
                                        const TextStyle(
                                            fontSize:
                                                10),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),

              const SizedBox(height: 90),
            ],
          ),
        );
      }),
    );
  }
}