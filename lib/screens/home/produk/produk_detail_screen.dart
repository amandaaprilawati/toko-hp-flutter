
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../models/produk.dart';
import '../../../services/produk_service.dart';

class ProdukFormScreen extends StatefulWidget {
  const ProdukFormScreen({super.key});

  @override
  State<ProdukFormScreen> createState() => _ProdukFormScreenState();
}

class _ProdukFormScreenState extends State<ProdukFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _namaC = TextEditingController();
  final _merekC = TextEditingController();
  final _hargaC = TextEditingController();
  final _ramC = TextEditingController();
  final _storageC = TextEditingController();
  final _bateraiC = TextEditingController();
  final _stokC = TextEditingController();
  final _deskripsiC = TextEditingController();

  bool _loading = false;

  @override
  void dispose() {
    _namaC.dispose();
    _merekC.dispose();
    _hargaC.dispose();
    _ramC.dispose();
    _storageC.dispose();
    _bateraiC.dispose();
    _stokC.dispose();
    _deskripsiC.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
    });

    try {
      final produk = Produk(
        id: 0,
        nama: _namaC.text.trim(),
        merek: _merekC.text.trim(),
        harga: int.parse(_hargaC.text),
        ram: _ramC.text.trim(),
        storage: _storageC.text.trim(),
        baterai: _bateraiC.text.trim(),
        stok: int.parse(_stokC.text),
        deskripsi: _deskripsiC.text.trim(),
      );

      final berhasil = await ProdukService.tambah(produk);

      if (!mounted) return;

      if (berhasil) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produk berhasil ditambahkan')),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal menambahkan produk')),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi kesalahan: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    bool angka = false,
    int maxLines = 1,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType:
            angka ? TextInputType.number : TextInputType.text,
        inputFormatters:
            angka ? [FilteringTextInputFormatter.digitsOnly] : null,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
        ),
        validator: (v) {
          if (v == null || v.trim().isEmpty) {
            return '$label wajib diisi';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah HP'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _field(_namaC, 'Nama HP',
                hint: 'Contoh: Galaxy A55'),
            _field(_merekC, 'Merek',
                hint: 'Contoh: Samsung'),
            _field(_hargaC, 'Harga', angka: true),
            _field(_ramC, 'RAM',
                hint: 'Contoh: 8 GB'),
            _field(_storageC, 'Penyimpanan',
                hint: 'Contoh: 256 GB'),
            _field(_bateraiC, 'Baterai',
                hint: 'Contoh: 5000 mAh'),
            _field(_stokC, 'Stok', angka: true),
            _field(_deskripsiC, 'Deskripsi', maxLines: 3),
            SizedBox(
              height: 48,
              child: FilledButton(
                onPressed: _loading ? null : _simpan,
                child: _loading
                    ? const CircularProgressIndicator()
                    : const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
