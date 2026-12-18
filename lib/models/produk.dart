class Produk {
  final int id;
  final String nama;
  final String merek;
  final int harga;
  final String ram;
  final String storage;
  final String baterai;
  final int stok;
  final String deskripsi;

  const Produk({
    required this.id,
    required this.nama,
    required this.merek,
    required this.harga,
    required this.ram,
    required this.storage,
    required this.baterai,
    required this.stok,
    required this.deskripsi,
  });

  String get namaLengkap => '$merek $nama';

  // Dari JSON (hasil API) menjadi objek Produk
  factory Produk.fromJson(Map<String, dynamic> j) => Produk(
        id: j['id'],
        nama: j['nama'],
        merek: j['merek'],
        harga: (j['harga'] as num).toInt(),
        ram: j['ram'] ?? '',
        storage: j['storage'] ?? '',
        baterai: j['baterai'] ?? '',
        stok: (j['stok'] as num).toInt(),
        deskripsi: j['deskripsi'] ?? '',
      );

  // Dari objek Produk menjadi JSON (untuk dikirim ke API)
  Map<String, dynamic> toJson() => {
        'nama': nama,
        'merek': merek,
        'harga': harga,
        'ram': ram,
        'storage': storage,
        'baterai': baterai,
        'stok': stok,
        'deskripsi': deskripsi,
      };
}