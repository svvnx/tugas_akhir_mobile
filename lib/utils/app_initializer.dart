// lib/utils/app_initializer.dart

import 'package:hive_flutter/hive_flutter.dart';

// Logika ini akan digunakan di Web karena tidak memerlukan path_provider.
Future<void> initializeHive() async {
  // Hive.initFlutter() otomatis menggunakan IndexedDB di Web.
  await Hive.initFlutter();
}
