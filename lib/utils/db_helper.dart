import 'package:hive_flutter/hive_flutter.dart';
import '../models/shoe_model.dart'; // Dari utils/ ke models/

// HiveBox Name
const String favoriteBoxName = 'favoriteShoesBox';

class DbHelper {
  late Box<ShoeModel> _favoriteBox;

  // Inisialisasi Box Favorit
  Future<void> init() async {
    // Pastikan Box dibuka
    _favoriteBox = await Hive.openBox<ShoeModel>(favoriteBoxName);
  }

  // CREATE/DELETE (Toggle)
  void toggleFavorite(ShoeModel shoe) {
    if (isFavorite(shoe.id)) {
      _favoriteBox.delete(shoe.id);
    } else {
      // Menggunakan ID sebagai kunci Hive, lebih mudah untuk mencari/menghapus
      _favoriteBox.put(shoe.id, shoe);
    }
  }

  // READ (Daftar semua favorit)
  List<ShoeModel> getFavorites() {
    return _favoriteBox.values.toList();
  }

  // READ (Cek status favorit)
  bool isFavorite(int shoeId) {
    return _favoriteBox.containsKey(shoeId);
  }
}
