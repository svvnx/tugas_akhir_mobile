// lib/utils/app_initializer.io.dart

import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

// Logika ini akan dipanggil oleh Dart hanya jika dart:io tersedia (Mobile/Desktop).
Future<void> initializeHive() async {
  try {
    // Ambil direktori penyimpanan dokumen aplikasi
    final appDocumentDir = await getApplicationDocumentsDirectory();

    // Inisialisasi Hive dengan path eksplisit
    await Hive.initFlutter(appDocumentDir.path);
  } catch (e) {
    // Handling error jika path_provider gagal (misalnya saat testing)
    print("Error getting application directory for Hive: $e");
    // Coba inisialisasi tanpa path sebagai fallback
    await Hive.initFlutter();
  }
}
