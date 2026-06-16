import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../controllers/detail_kelas_controller.dart';

class DetailKelasView extends GetView<DetailKelasController> {
  const DetailKelasView({super.key});

  Widget detailItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xffC7DEC8),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xffC7DEC8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xff2E8B3C),
              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = (Get.arguments ?? {}) as Map<String, dynamic>;

    return Scaffold(
      backgroundColor: const Color(0xffF3F5F4),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff74B676),
        centerTitle: true,
        title: const Text(
          'Detail Kelas',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // CARD HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 28,
                horizontal: 20,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff74B676),
                    Color(0xff8CC79A),
                  ],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    backgroundImage:
                        (data['foto_dosen'] != null &&
                                data['foto_dosen']
                                    .toString()
                                    .isNotEmpty)
                            ? NetworkImage(data['foto_dosen'])
                            : null,
                    child:
                        (data['foto_dosen'] == null ||
                                data['foto_dosen']
                                    .toString()
                                    .isEmpty)
                            ? const Icon(
                              Icons.person,
                              size: 45,
                              color: Color(0xff74B676),
                            )
                            : null,
                  ),

                  const SizedBox(height: 15),

                  Text(
                    data['pengampu'] ?? '-',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    data['nama_kelas'] ?? '-',
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // DETAIL ITEM
            detailItem(
              icon: Icons.menu_book_rounded,
              title: 'Nama Kelas',
              value: data['nama_kelas'] ?? '-',
            ),

            detailItem(
              icon: Icons.person,
              title: 'Pengampu',
              value: data['pengampu'] ?? '-',
            ),

            detailItem(
              icon: Icons.location_on,
              title: 'Ruangan',
              value: data['ruangan'] ?? '-',
            ),

            detailItem(
              icon: Icons.access_time_filled,
              title: 'Jam Kelas',
              value: data['jam'] ?? '-',
            ),

            const SizedBox(height: 25),

            // BUTTON
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade400,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      Get.defaultDialog(
                        title: 'Hapus Kelas',
                        middleText:
                            'Yakin ingin menghapus kelas ${data['nama_kelas']}?',
                        textConfirm: 'Hapus',
                        textCancel: 'Batal',
                        confirmTextColor: Colors.white,
                        buttonColor: Colors.red.shade400,
                        onConfirm: () async {
                          Get.back();

                          await controller.deleteKelas(
                            data['id'] ?? '',
                          );

                          Get.back();
                        },
                      );
                    },
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Hapus',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff2F5D50),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      Get.toNamed(
                        Routes.EDIT_KELAS,
                        arguments: data,
                      );
                    },
                    icon: const Icon(
                      Icons.edit,
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Edit',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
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