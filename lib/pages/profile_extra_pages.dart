import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

// ===== Data sementara (hilang kalau app di-restart) =====
final List<String> riwayatPencarian = [
  'Gelang charm',
  'Gelang rantai emas',
  'Gelang couple',
];

final List<String> favorit = [
  'Gelang Pelangi',
  'Gelang Klasik Coklat',
];

class AlamatItem {
  String label;
  String nama;
  String telp;
  String detail;
  bool utama;
  AlamatItem({
    required this.label,
    required this.nama,
    required this.telp,
    required this.detail,
    this.utama = false,
  });
}

final List<AlamatItem> daftarAlamat = [];

// Kerangka halaman: tombol back, judul, isi
Widget _kerangka(String judul, Widget isi, {Widget? bawah}) {
  return Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BackCircle(),
            const SizedBox(height: 8),
            Text(judul,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Expanded(child: isi),
            if (bawah != null) ...[const SizedBox(height: 12), bawah],
          ],
        ),
      ),
    ),
  );
}

ButtonStyle _tombol() => ElevatedButton.styleFrom(
      backgroundColor: kBrownMid,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    );

// ===== Riwayat Pencarian =====
class RiwayatPencarianPage extends StatefulWidget {
  const RiwayatPencarianPage({super.key});

  @override
  State<RiwayatPencarianPage> createState() => _RiwayatPencarianPageState();
}

class _RiwayatPencarianPageState extends State<RiwayatPencarianPage> {
  @override
  Widget build(BuildContext context) {
    return _kerangka(
      'Riwayat Pencarian',
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kPanel,
          borderRadius: BorderRadius.circular(8),
        ),
        child: riwayatPencarian.isEmpty
            ? const Center(child: Text('Belum ada riwayat pencarian'))
            : ListView.separated(
                itemCount: riwayatPencarian.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) {
                  final q = riwayatPencarian[i];
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.history, size: 18, color: kBrownMid),
                        const SizedBox(width: 10),
                        Expanded(
                            child: Text(q,
                                style: const TextStyle(fontSize: 12))),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () =>
                              setState(() => riwayatPencarian.removeAt(i)),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
      bawah: riwayatPencarian.isEmpty
          ? null
          : SizedBox(
              width: double.infinity,
              height: 42,
              child: ElevatedButton(
                onPressed: () => setState(riwayatPencarian.clear),
                style: _tombol(),
                child: const Text('Hapus Semua',
                    style: TextStyle(fontSize: 11)),
              ),
            ),
    );
  }
}

// ===== Favorit =====
class FavoritPage extends StatefulWidget {
  const FavoritPage({super.key});

  @override
  State<FavoritPage> createState() => _FavoritPageState();
}

class _FavoritPageState extends State<FavoritPage> {
  @override
  Widget build(BuildContext context) {
    return _kerangka(
      'Favorit',
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kPanel,
          borderRadius: BorderRadius.circular(8),
        ),
        child: favorit.isEmpty
            ? const Center(child: Text('Belum ada desain favorit'))
            : ListView.separated(
                itemCount: favorit.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) {
                  final nama = favorit[i];
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 18, color: kBrownMid),
                        const SizedBox(width: 10),
                        Expanded(
                            child: Text(nama,
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600))),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 18),
                          onPressed: () {
                            setState(() => favorit.removeAt(i));
                            showMsg(context, 'Dihapus dari favorit');
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

// ===== Alamat =====
class AlamatPage extends StatefulWidget {
  const AlamatPage({super.key});

  @override
  State<AlamatPage> createState() => _AlamatPageState();
}

class _AlamatPageState extends State<AlamatPage> {
  Future<void> _tambah() async {
    final baru = await Navigator.push<AlamatItem>(
      context,
      MaterialPageRoute(builder: (_) => const TambahAlamatPage()),
    );
    if (baru == null || !mounted) return;
    setState(() {
      if (daftarAlamat.isEmpty) baru.utama = true;
      daftarAlamat.add(baru);
    });
  }

  void _jadikanUtama(AlamatItem a) {
    setState(() {
      for (final x in daftarAlamat) {
        x.utama = identical(x, a);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _kerangka(
      'Alamat',
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kPanel,
          borderRadius: BorderRadius.circular(8),
        ),
        child: daftarAlamat.isEmpty
            ? const Center(child: Text('Belum ada alamat'))
            : ListView.separated(
                itemCount: daftarAlamat.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final a = daftarAlamat[i];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(a.label,
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700)),
                            if (a.utama) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: kBrownMid,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text('Utama',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 9)),
                              ),
                            ],
                            const Spacer(),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18),
                              onPressed: () {
                                setState(() {
                                  final hapusUtama = a.utama;
                                  daftarAlamat.removeAt(i);
                                  if (hapusUtama && daftarAlamat.isNotEmpty) {
                                    daftarAlamat.first.utama = true;
                                  }
                                });
                              },
                            ),
                          ],
                        ),
                        Text('${a.nama} | ${a.telp}',
                            style: const TextStyle(fontSize: 10)),
                        const SizedBox(height: 2),
                        Text(a.detail, style: const TextStyle(fontSize: 10)),
                        if (!a.utama)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => _jadikanUtama(a),
                              child: const Text('Jadikan utama',
                                  style: TextStyle(
                                      fontSize: 10, color: kBrownMid)),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
      ),
      bawah: SizedBox(
        width: double.infinity,
        height: 44,
        child: ElevatedButton(
          onPressed: _tambah,
          style: _tombol(),
          child: const Text('Tambah Alamat'),
        ),
      ),
    );
  }
}

// ===== Tambah Alamat =====
class TambahAlamatPage extends StatefulWidget {
  const TambahAlamatPage({super.key});

  @override
  State<TambahAlamatPage> createState() => _TambahAlamatPageState();
}

class _TambahAlamatPageState extends State<TambahAlamatPage> {
  final _label = TextEditingController();
  final _nama = TextEditingController();
  final _telp = TextEditingController();
  final _detail = TextEditingController();

  @override
  void dispose() {
    _label.dispose();
    _nama.dispose();
    _telp.dispose();
    _detail.dispose();
    super.dispose();
  }

  Widget _field(String label, TextEditingController c,
      {TextInputType? type, int lines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextField(
        controller: c,
        keyboardType: type,
        maxLines: lines,
        style: const TextStyle(color: Colors.white, fontSize: 12),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70, fontSize: 11),
          floatingLabelStyle:
              const TextStyle(color: Colors.white, fontSize: 11),
          filled: true,
          fillColor: kBrownMid,
          isDense: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  void _simpan() {
    if (_nama.text.trim().isEmpty ||
        _telp.text.trim().isEmpty ||
        _detail.text.trim().isEmpty) {
      showMsg(context, 'Nama, telepon, dan alamat wajib diisi');
      return;
    }
    Navigator.pop(
      context,
      AlamatItem(
        label: _label.text.trim().isEmpty ? 'Alamat' : _label.text.trim(),
        nama: _nama.text.trim(),
        telp: _telp.text.trim(),
        detail: _detail.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          children: [
            const Align(alignment: Alignment.centerLeft, child: BackCircle()),
            const SizedBox(height: 4),
            const Center(
              child: Text('Tambah Alamat',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 16),
            _field('Label (Rumah, Kantor, dll)', _label),
            _field('Nama Penerima', _nama),
            _field('Nomor Telephone', _telp, type: TextInputType.phone),
            _field('Alamat Lengkap', _detail,
                type: TextInputType.multiline, lines: 3),
            const SizedBox(height: 30),
            Center(
              child: SizedBox(
                width: 180,
                height: 40,
                child: ElevatedButton(
                  onPressed: _simpan,
                  style: _tombol(),
                  child: const Text('Simpan Alamat',
                      style: TextStyle(fontSize: 11)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}