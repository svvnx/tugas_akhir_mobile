import 'package:hive/hive.dart';

// Import file sendiri untuk part (tetap gunakan part)
part 'shoe_model.g.dart';

// ... sisa kode model ...
// =======================================================
// MODEL UTAMA: SHOE MODEL (typeId: 0)
// =======================================================

@HiveType(typeId: 0)
class ShoeModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final double price;
  @HiveField(3)
  final String description;
  @HiveField(4)
  final CategoryModel category;
  @HiveField(5)
  final List<String> images;

  ShoeModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.images,
  });

  factory ShoeModel.fromJson(Map<String, dynamic> json) {
    // Penanganan harga yang bisa berupa int atau double
    final priceValue = json['price'];
    double parsedPrice =
        (priceValue is int) ? priceValue.toDouble() : priceValue;

    return ShoeModel(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      price: parsedPrice,
      description: json['description'] ?? 'No Description',
      // Pastikan category tidak null sebelum diolah
      category: CategoryModel.fromJson(
          json['category'] ?? {'id': 0, 'name': 'Unknown'}),
      images: List<String>.from(json['images'] ?? []),
    );
  }
}

// =======================================================
// SUB-MODEL: CATEGORY MODEL (typeId: 1)
// =======================================================

@HiveType(typeId: 1)
class CategoryModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;

  // --- KODE TELAH DIPERBAIKI (Hanya satu 'required') ---
  CategoryModel({required this.id, required this.name});
  // ----------------------------------------------------

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'N/A',
    );
  }
}
