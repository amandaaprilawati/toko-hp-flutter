
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produk.dart';

const baseUrl = 'http://192.168.1.x:8080/api';

class ProdukService {
  static const _headers = {
    'Content-Type': 'application/json',
  };

  // GET: Mengambil semua produk
  static Future<List<Produk>> ambilSemua() async {
    final res = await http.get(
      Uri.parse('$baseUrl/handphone'),
      headers: _headers,
    );

    if (res.statusCode != 200) {
      throw Exception('Gagal memuat produk: ${res.body}');
    }

    final decoded = jsonDecode(res.body);
    final list = decoded is List ? decoded : decoded['data'] as List;

    return list.map((e) => Produk.fromJson(e)).toList();
  }

  // Pencarian produk
  static Future<List<Produk>> cari({
    String query = '',
    String merek = 'Semua',
  }) async {
    final semua = await ambilSemua();
    final q = query.toLowerCase().trim();

    return semua.where((p) {
      final cocokMerek = merek == 'Semua' || p.merek == merek;
      final cocokNama =
          q.isEmpty || p.namaLengkap.toLowerCase().contains(q);

      return cocokMerek && cocokNama;
    }).toList();
  }

  // Daftar merek
  static List<String> daftarMerek(List<Produk> semua) {
    return ['Semua', ...semua.map((p) => p.merek).toSet()];
  }

  // POST: Tambah produk
  static Future<bool> tambah(Produk p) async {
    final res = await http.post(
      Uri.parse('$baseUrl/handphone'),
      headers: _headers,
      body: jsonEncode(p.toJson()),
    );

    return res.statusCode == 200 || res.statusCode == 201;
  }

  // PUT: Ubah produk
  static Future<bool> ubah(Produk p) async {
    final res = await http.put(
      Uri.parse('$baseUrl/handphone/${p.id}'),
      headers: _headers,
      body: jsonEncode(p.toJson()),
    );

    return res.statusCode == 200;
  }

  // DELETE: Hapus produk
  static Future<bool> hapus(int id) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/handphone/$id'),
    );

    return res.statusCode == 200 || res.statusCode == 204;
  }
}
