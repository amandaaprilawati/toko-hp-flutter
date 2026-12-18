import 'package:flutter/material.dart';
import '../models/produk.dart';
import '../utils/format.dart';

class ProdukCard extends StatelessWidget {
  final Produk produk;
  final VoidCallback onTap;

  const ProdukCard({super.key, required this.produk, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: const CircleAvatar(child: Icon(Icons.smartphone)),
        title: Text(produk.namaLengkap),
        subtitle: Text('${produk.ram} | ${produk.storage} | ${produk.baterai}'),
        trailing: Text(
          rupiah(produk.harga),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),
    );
  }
}