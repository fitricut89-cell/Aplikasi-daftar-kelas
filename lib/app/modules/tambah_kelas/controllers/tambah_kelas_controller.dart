import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TambahKelasController extends GetxController {
  final isLoading = false.obs;
  final formKey = GlobalKey<FormState>();

  final namaKelas = TextEditingController();
  final pengampu = TextEditingController();
  final ruangan = TextEditingController();
  final jam = TextEditingController();

  Future<void> addClass() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    try {
      isLoading.value = true;

      final ref = await FirebaseFirestore.instance.collection('kelas').add({
        'nama_kelas': namaKelas.text.trim(),
        'pengampu': pengampu.text.trim(),
        'ruangan': ruangan.text.trim(),
        'jam': jam.text.trim(),
        'foto_dosen':
            'https://drive.google.com/1KS9ZMTXULyWjkdlZCjNbRrp2R4qzKePF/view',
        'created_at': FieldValue.serverTimestamp(),
      });

      await ref.update({'id': ref.id});

      Get.snackbar('Sukses', 'Kelas berhasil ditambahkan');
      Get.back();
    } catch (e) {
      Get.snackbar('Gagal', 'Terjadi kesalahan: $e');
    } finally {
      isLoading.value = false;
    }
  }

  String? validator(String? v) =>
      v == null || v.trim().isEmpty ? 'Wajib diisi' : null;

  @override
  void onClose() {
    namaKelas.dispose();
    pengampu.dispose();
    ruangan.dispose();
    jam.dispose();
    super.onClose();
  }
}