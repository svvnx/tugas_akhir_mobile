import 'package:flutter/material.dart';
import '../models/shoe_model.dart';
import '../services/api_service.dart';
import '../utils/db_helper.dart';

class ShoeProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final DbHelper _dbHelper = DbHelper();

  // State untuk API (data mentah)
  List<ShoeModel> _shoes = [];

  // State BARU untuk Pencarian
  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // --- GETTERS ---
  List<ShoeModel> get shoes => _shoes;
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // State untuk Favorites
  List<ShoeModel> get favorites => _dbHelper.getFavorites();

  // GETTER PENTING: Daftar Sepatu yang Sudah Difilter
  List<ShoeModel> get filteredShoes {
    if (_searchQuery.isEmpty) {
      return _shoes; // Tampilkan semua jika query kosong
    }
    final queryLower = _searchQuery.toLowerCase();

    // Filter sepatu berdasarkan judul atau kategori
    return _shoes.where((shoe) {
      final nameMatches = shoe.title.toLowerCase().contains(queryLower);
      final categoryMatches =
          shoe.category.name.toLowerCase().contains(queryLower);
      return nameMatches || categoryMatches;
    }).toList();
  }

  ShoeProvider() {
    // Inisialisasi DB Helper dan kemudian memanggil fetchShoes()
    _dbHelper.init().then((_) {
      fetchShoes();
    });
  }

  // --- API Methods ---
  Future<void> fetchShoes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _shoes = await _apiService.fetchShoes();
    } catch (e) {
      final errorString = e.toString();
      _errorMessage = errorString.contains('Failed to connect') ||
              errorString.contains('Failed to load')
          ? 'Gagal memuat data. Cek koneksi internet Anda atau status API.'
          : 'Terjadi kesalahan tidak terduga: ${errorString.split(':').last.trim()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // --- FUNGSI BARU: Mengatur Query Pencarian ---
  void setSearchQuery(String query) {
    _searchQuery = query;
    // Panggil notifyListeners() untuk memperbarui tampilan filteredShoes di UI
    notifyListeners();
  }

  // --- Local DB Methods ---
  void toggleFavorite(ShoeModel shoe) {
    _dbHelper.toggleFavorite(shoe);
    notifyListeners();
  }

  bool isFavorite(int shoeId) {
    return _dbHelper.isFavorite(shoeId);
  }
}
