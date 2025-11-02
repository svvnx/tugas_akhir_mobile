import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shoe_provider.dart';
import '../models/shoe_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Navigator.pushNamed(context, '/favorite'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () =>
                Navigator.pushNamed(context, '/profile'), // Settings
          ),
        ],
      ),
      body: Consumer<ShoeProvider>(
        builder: (context, provider, child) {
          // Ambil data yang sudah difilter (dari ShoeProvider yang baru)
          final displayShoes = provider.filteredShoes;

          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(provider.errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red)),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: provider.fetchShoes,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Menggunakan Column untuk menempatkan Search Bar dan Grid
          return Column(
            children: [
              // KOTAK PENCARIAN (BARU)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Cari Produk...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onChanged: (value) {
                    // Memanggil fungsi setSearchQuery di provider
                    provider.setSearchQuery(value);
                  },
                ),
              ),

              // BAGIAN UTAMA GRID
              Expanded(
                child: displayShoes.isEmpty && provider.searchQuery.isNotEmpty
                    ? const Center(
                        child: Text(
                            'Tidak ada produk yang cocok dengan pencarian Anda.'))
                    : displayShoes.isEmpty && provider.searchQuery.isEmpty
                        // Menggantikan provider.shoes.isEmpty
                        ? const Center(
                            child: Text('Tidak ada produk ditemukan.'))
                        : RefreshIndicator(
                            onRefresh: provider.fetchShoes,
                            child: GridView.builder(
                              padding: const EdgeInsets.all(10),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.7,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                              ),
                              // Menggunakan displayShoes (filteredShoes)
                              itemCount: displayShoes.length,
                              itemBuilder: (context, index) {
                                // Menggunakan displayShoes (filteredShoes)
                                return ShoeGridCard(shoe: displayShoes[index]);
                              },
                            ),
                          ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class ShoeGridCard extends StatelessWidget {
  final ShoeModel shoe;
  const ShoeGridCard({super.key, required this.shoe});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ShoeProvider>(context);
    final isFav = provider.isFavorite(shoe.id);

    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, '/detail', arguments: shoe);
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk
            Expanded(
              child: Image.network(
                shoe.images.isNotEmpty
                    ? shoe.images[0]
                    : 'https://via.placeholder.com/400',
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[200],
                  child: const Center(child: Icon(Icons.broken_image)),
                ),
              ),
            ),

            // Detail Teks
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shoe.title,
                    style: Theme.of(context).textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rp ${shoe.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                ],
              ),
            ),

            // Tombol Favorit
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : null,
                ),
                onPressed: () => provider.toggleFavorite(shoe),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
