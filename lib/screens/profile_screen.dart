import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

import '../providers/theme_provider.dart';

// Dikonversi ke StatefulWidget untuk mengelola fungsi image_picker
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Logic dan state untuk akses kamera/galeri
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      // Berhasil memilih/mengambil gambar
      String sourceText = source == ImageSource.camera ? "Kamera" : "Galeri";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'Gambar berhasil dipilih dari $sourceText! (File: ${pickedFile.name})')),
      );
      // Di sini Anda bisa menambahkan setState() jika ingin menampilkan gambar
    } else {
      // Pengguna membatalkan
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pembatalan pemilihan gambar.')),
      );
    }
  }

  // Dialog yang muncul untuk memilih sumber (Kamera atau Galeri)
  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Akses Kamera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Pilih dari Galeri'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Akses Provider di sini
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil / Pengaturan'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          // Section: Pengaturan Tema (Shared Preferences)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Pengaturan Tampilan (Shared Preferences)',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Sistem Default'),
            value: ThemeMode.system,
            groupValue: themeProvider.themeMode,
            onChanged: (mode) => themeProvider.setThemeMode(mode!),
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Terang (Light)'),
            value: ThemeMode.light,
            groupValue: themeProvider.themeMode,
            onChanged: (mode) => themeProvider.setThemeMode(mode!),
          ),
          RadioListTile<ThemeMode>(
            title: const Text('Gelap (Dark)'),
            value: ThemeMode.dark,
            groupValue: themeProvider.themeMode,
            onChanged: (mode) => themeProvider.setThemeMode(mode!),
          ),

          const Divider(),

          // Section BARU: AKSI KAMERA/GALERI
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Fitur Tambahan',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          // LIST TILE BARU UNTUK AKSES KAMERA/GALERI
          ListTile(
            leading: const Icon(Icons.camera_enhance),
            title: const Text('Unggah Foto / Akses Kamera'),
            trailing: const Icon(Icons.chevron_right),
            onTap: _showImageSourceDialog, // Memanggil dialog sumber
          ),

          const Divider(),

          // Section: Informasi Proyek (Sesuai Persyaratan Presentasi)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Informasi Proyek Praktikum',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Nama Aplikasi'),
            subtitle: const Text('Final Project Mobile - Katalog Sepatu'),
          ),
          ListTile(
            title: const Text('Link API'),
            subtitle: const Text(
                'https://api.escuelajs.co/api/v1/products?offset=0&limit=15'),
          ),
          ListTile(
            title: const Text('Local Database'),
            subtitle: const Text('Hive (untuk menyimpan daftar Favorit)'),
          ),
        ],
      ),
    );
  }
}
