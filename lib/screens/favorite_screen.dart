import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shoe_provider.dart';
import '../models/shoe_model.dart';
import 'home_screen.dart'; // Import lokal antar screens/

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ShoeProvider>(context);
    final favoriteShoes = provider.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk Favorit'),
        centerTitle: true,
      ),
      body: favoriteShoes.isEmpty
          ? const Center(
              child: Text(
                'Belum ada  di daftar favorit Anda.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: favoriteShoes.length,
              itemBuilder: (context, index) {
                // Menggunakan card yang sama dengan home_screen
                return ShoeGridCard(shoe: favoriteShoes[index]);
              },
            ),
    );
  }
}
