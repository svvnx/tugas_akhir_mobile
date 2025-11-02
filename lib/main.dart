import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

// --- Import Providers dan Screens (Relatif) ---
import 'providers/shoe_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/favorite_screen.dart';
import 'screens/profile_screen.dart';

// --- Import Models ---
import 'models/shoe_model.dart';

// --- IMPORT KONDISIONAL (SOLUSI WEB & MOBILE) ---
// Jika dart:io tersedia (Mobile/Desktop), pakai app_initializer.io.dart.
// Jika tidak (Web), pakai app_initializer.dart.
import 'utils/app_initializer.dart'
    if (dart.library.io) 'utils/app_initializer.io.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Inisialisasi Hive menggunakan fungsi yang sudah disaring per platform
  try {
    await initializeHive();

    // 2. Registrasi Adapter (PENTING!)
    if (!Hive.isAdapterRegistered(ShoeModelAdapter().typeId)) {
      Hive.registerAdapter(ShoeModelAdapter());
      // CategoryModel tetap harus didaftarkan
      Hive.registerAdapter(CategoryModelAdapter());
    }
  } catch (e) {
    print('Global Hive Initialization Error: $e');
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => ShoeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Final Project Mobile - Shoes App',
      debugShowCheckedModeBanner: false,

      // Implementasi Tema
      themeMode: themeProvider.themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(elevation: 1),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(elevation: 1),
      ),

      // Definisi Rute (Navigation)
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/detail': (context) => const DetailScreen(),
        '/favorite': (context) => const FavoriteScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
