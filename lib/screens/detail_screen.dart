// lib/screens/detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/shoe_model.dart'; // Naik satu tingkat ke models/
import '../providers/shoe_provider.dart'; // Naik satu tingkat ke providers/

// ... sisa kode DetailScreen ...

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil data produk dari argumen navigasi
    final shoe = ModalRoute.of(context)!.settings.arguments as ShoeModel;
    final shoeProvider = Provider.of<ShoeProvider>(context);
    final isFav = shoeProvider.isFavorite(shoe.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(shoe.title, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: () => shoeProvider.toggleFavorite(shoe),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk (Gambar pertama dari list images)
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.network(
                  shoe.images.isNotEmpty
                      ? shoe.images[0]
                      : 'https://via.placeholder.com/400',
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 300,
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    child: const Center(
                        child: Icon(Icons.image_not_supported, size: 50)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Harga dan Kategori
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Rp ${shoe.price.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                Chip(
                  label: Text(shoe.category.name),
                  backgroundColor:
                      Theme.of(context).colorScheme.secondaryContainer,
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Deskripsi
            Text(
              'Deskripsi Produk',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Divider(),
            Text(shoe.description),

            const SizedBox(height: 30),

            // Tombol Aksi
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(
                            'Produk ditambahkan ke keranjang (Cuma snackbar doang)')),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Tambahkan ke Keranjang'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
