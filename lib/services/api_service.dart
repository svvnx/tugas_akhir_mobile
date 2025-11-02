import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/shoe_model.dart'; // Import relatif

class ApiService {
  // Ganti ke base URL tanpa filter, untuk memastikan data terambil.
  static const String _baseUrl =
      'https://api.escuelajs.co/api/v1/products?offset=0&limit=15';

  Future<List<ShoeModel>> fetchShoes() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        // Response berupa List<dynamic>
        List<dynamic> jsonList = jsonDecode(response.body);

        // Mapping ke ShoeModel
        List<ShoeModel> shoes =
            jsonList.map((json) => ShoeModel.fromJson(json)).toList();

        // Ambil hanya 10 item teratas atau produk yang berharga di atas 0
        // Jika semua produk dianggap sepatu untuk demo:
        return shoes.where((s) => s.price > 0).take(10).toList();
      } else {
        // Gagal mengambil data
        throw Exception(
            'Failed to load products. Status Code: ${response.statusCode}');
      }
    } catch (e) {
      // Catch kegagalan koneksi atau malformed JSON
      throw Exception('Failed to connect to API or parse data: $e');
    }
  }
}
