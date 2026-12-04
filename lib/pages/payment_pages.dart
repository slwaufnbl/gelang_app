import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/core/helpers.dart';
import 'package:gelang_app/data/models.dart';
import 'package:gelang_app/pages/pesanan_saya_page.dart';
import 'package:gelang_app/widgets/asset_pic.dart';
import 'package:gelang_app/widgets/common_widgets.dart';

// Baris "label ...... nilai"
class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  const InfoRow(this.label, this.value, {super.key, this.bold = false});

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: bold ? 13 : 10,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}

// ===== Kode Pembayaran =====
class KodePembayaranPage extends StatefulWidget {
  final Pesanan pesanan;
  const KodePembayaranPage({super.key, required this.pesanan});

  @override
  State<KodePembayaranPage> createState() => _KodePembayaranPageState();
}

class _KodePembayaranPageState extends State<KodePembayaranPage> {
  static const String _va = '8808123456789012';

  late final DateTime _batas;
  Timer? _timer;
  Duration _sisa = Duration.zero;

  bool get _qris => widget.pesanan.metode == 'QRIS';

  Duration _selisih() {
    final s = _batas.difference(DateTime.now());
    return s.isNegative ? Duration.zero : s;
  }

  @override
  void initState() {
    super.initState();
    _batas = widget.pesanan.waktu.add(const Duration(hours: 24));
    _sisa = _selisih();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _sisa = _selisih());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _fmt(Duration d) =>
      '${dua(d.inHours)}:${dua(d.inMinutes % 60)}:${dua(d.inSeconds % 60)}';

  void _bayar() {
    widget.pesanan.waktuBayar = DateTime.now();
    widget.pesanan.status = 1;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => KonfirmasiPembayaranPage(pesanan: widget.pesanan),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pesanan;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: const Center(child: BackCircle()),
        title: const Text('Kode Pembayaran',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Menunggu Pembayaran',
                    style: TextStyle(fontSize: 10)),
                Text(rupiah(p.total),
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('Kadaluarsa dalam',
                        style: TextStyle(fontSize: 10)),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(_fmt(_sisa),
                          style: const TextStyle(fontSize: 10)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Text('Jatuh tempo pada',
                        style: TextStyle(fontSize: 10)),
                    const Spacer(),
                    Text(fmtTanggal(_batas),
                        style: const TextStyle(fontSize: 10)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.metode, style: const TextStyle(fontSize: 10)),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  height: 220,
                  color: Colors.white,
                  child: Center(
                    child: _qris
                        ? const AssetPic('qris.png',
                            width: 200, height: 200, fit: BoxFit.contain)
                        : const Text(
                            '8808 1234 5678 9012',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_qris) {
                        showMsg(context, 'Kode QR disimpan');
                      } else {
                        Clipboard.setData(const ClipboardData(text: _va));
                        showMsg(context, 'Nomor VA disalin');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kBrownMid,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                    ),
                    child: Text(_qris ? 'Simpan Kode QR' : 'Salin Nomor',
                        style: const TextStyle(fontSize: 11)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 44,
            child: ElevatedButton(
              onPressed: _bayar,
              style: ElevatedButton.styleFrom(
                backgroundColor: kBrownDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Saya Sudah Bayar'),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== Konfirmasi Pembayaran =====
class KonfirmasiPembayaranPage extends StatelessWidget {
  final Pesanan pesanan;
  const KonfirmasiPembayaranPage({super.key, required this.pesanan});

  @override
  Widget build(BuildContext context) {
    final p = pesanan;
    final item = p.items.first;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: const Center(child: BackCircle()),
        title: const Text('Konfirmasi Pembayaran',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                InfoRow('Metode Pembayaran', p.metode),
                InfoRow('No. Referensi', '#${p.invoice}'),
                InfoRow(
                  'Waktu Pembayaran',
                  p.waktuBayar == null ? '-' : fmtWaktu(p.waktuBayar!),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kPanel,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ringkasan Pesanan',
                    style:
                        TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    DesainImage(item.desain, width: 72, height: 42, radius: 4),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.desain.nama,
                            style: const TextStyle(
                                fontSize: 10, fontWeight: FontWeight.w600)),
                        Text('${p.jumlahBarang} Barang',
                            style: const TextStyle(fontSize: 10)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                InfoRow('Subtotal', rupiah(p.subtotal)),
                InfoRow('Ongkos Kirim', rupiah(p.ongkir)),
                InfoRow('Biaya Layanan', rupiah(p.layanan)),
                const Divider(),
                InfoRow('Total', rupiah(p.total), bold: true),
              ],
            ),
          ),
          const SizedBox(height: 40),
          SizedBox(
            height: 42,
            child: ElevatedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const PesananSayaPage()),
                (r) => r.isFirst,
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: kBrownMid,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Lihat Pesanan', style: TextStyle(fontSize: 11)),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 42,
            child: ElevatedButton(
              onPressed: () => showSoon(context, 'Unduh bukti pembayaran'),
              style: ElevatedButton.styleFrom(
                backgroundColor: kBrownDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              child: const Text('Unduh Bukti Pembayaran',
                  style: TextStyle(fontSize: 11)),
            ),
          ),
        ],
      ),
    );
  }
}