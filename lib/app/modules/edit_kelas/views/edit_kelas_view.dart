import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/edit_kelas_controller.dart';

class EditKelasView extends GetView<EditKelasController> {
  const EditKelasView({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF74B374);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: green,
        title: const Text(
          'Edit Kelas',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: green,
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.edit, color: green),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Edit Data Kelas',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            buildInput(
              'Nama Kelas',
              Icons.book,
              controller.namaKelasController,
            ),

            buildInput(
              'Pengampu',
              Icons.person,
              controller.pengampuController,
            ),

            buildInput(
              'Ruangan',
              Icons.location_on,
              controller.ruanganController,
            ),

            buildInput(
              'Jam',
              Icons.access_time,
              controller.jamController,
              readOnly: true,
              onTap: () async {
                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (time != null) {
                  controller.jamController.text =
                      time.format(context);
                }
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: green,
                ),
                onPressed: controller.updateKelas,
                child: const Text(
                  'Simpan',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInput(
    String label,
    IconData icon,
    TextEditingController controller, {
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.green),
          labelText: label,
          border: InputBorder.none,
        ),
      ),
    );
  }
}